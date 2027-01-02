# check=skip=InvalidDefaultArgInFrom
ARG NODE_VERSION
ARG RUBY_VERSION
FROM node:${NODE_VERSION}-slim AS nodedeps
ARG NPM_VERSION

RUN npm install --global "npm@${NPM_VERSION:?NPM_VERSION build argument is required}" --no-audit --no-fund

WORKDIR /build/vue

# Copy only package metadata first for deterministic caching
COPY vue/package.json vue/package-lock.json ./

# Deterministic install
RUN npm ci --no-audit --no-fund

# Keep Pagefind's platform-specific static binary for the documentation build.
# Extracting here (before copying Vue source) lets docsbuild run in parallel
# with Vite and stay cached across Vue-only edits.
RUN cp "$(node -e "const name = '@pagefind/' + process.platform + '-' + process.arch + '/bin/pagefind_extended'; process.stdout.write(require.resolve(name))")" /tmp/pagefind && \
    cp node_modules/pagefind/LICENSE/LICENSE /tmp/pagefind-LICENSE

FROM nodedeps AS nodebuild

# Copy only Vite inputs (excluding vue/tests so test edits don't bust Vite builds)
COPY vue/index.html vue/vite.config.js ./
COPY vue/src ./src

# Copy only the Rails files Vite imports so unrelated config/ edits don't bust Vite builds
WORKDIR /build/
COPY config/doctypes.yml ./config/doctypes.yml
COPY config/locales/client.*.yml ./config/locales/
COPY docs/help/locales.yml ./docs/help/locales.yml
WORKDIR /build/vue

# Build Vite assets
RUN NODE_OPTIONS=--max-old-space-size=2048 npm run build

FROM ruby:${RUBY_VERSION}-slim AS rubybase

ENV RAILS_LOG_TO_STDOUT=1 \
    RAILS_SERVE_STATIC_FILES=1 \
    RAILS_ENV=production \
    BUNDLE_WITHOUT=development \
    TZ=UTC

WORKDIR /loomio

# Base dependencies
RUN apt-get update -qq && \
    apt-get install -y \
      ca-certificates \
      curl \
      gnupg \
      unzip \
      build-essential \
      git \
      libjemalloc2 \
      libvips \
      ffmpeg \
      poppler-utils \
      sudo \
      imagemagick \
      libyaml-dev \
      libpq-dev && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /usr/share/doc /usr/share/man

# Unprivileged user and socket mountpoint for the TASK=hotcell media-processing sidecar.
RUN groupadd --gid 10001 hotcell && \
    useradd --uid 10001 --gid 10001 --no-create-home --shell /usr/sbin/nologin hotcell && \
    mkdir -p /run/hotcell/cell && \
    chown -R hotcell:hotcell /run/hotcell

# Copy Ruby dependency metadata first (better cache)
COPY Gemfile Gemfile.lock .ruby-version ./

# Install Ruby gems
RUN bundle install && \
    bundle exec bootsnap precompile --gemfile

# Install isolated Hot Cell sidecar bundle (used only by TASK=hotcell; never loads Rails)
COPY hotcell/Gemfile hotcell/Gemfile.lock ./hotcell/
RUN BUNDLE_GEMFILE=/loomio/hotcell/Gemfile \
    BUNDLE_PATH=/loomio/hotcell/bundle \
    BUNDLE_WITHOUT=development \
    BUNDLE_FROZEN=true \
    bundle install

# Build the static help site in its own stage so app/ and vue/src/ edits don't
# rebuild docs or Pagefind, and build-only binaries (node, pagefind) stay out of
# the runtime image.
FROM rubybase AS docsbuild

COPY lib/version.rb lib/translation_glossary.rb ./lib/
COPY config/locales/glossary.yml ./config/locales/glossary.yml
COPY vue/tests/playwright/fixtures.mjs vue/tests/playwright/screenshotFixtures.mjs ./vue/tests/playwright/
COPY vue/tests/playwright/helpers ./vue/tests/playwright/helpers
COPY vue/tests/playwright/screenshots ./vue/tests/playwright/screenshots
COPY docs/help ./docs/help

# Build the static site from this checkout. CI reports documentation failures;
# deployment continues without serving an incomplete site if this build fails.
RUN --mount=from=nodedeps,source=/usr/local/bin/node,target=/usr/local/bin/node \
    --mount=from=nodedeps,source=/tmp/pagefind,target=/usr/local/bin/pagefind \
    --mount=from=nodedeps,source=/tmp/pagefind-LICENSE,target=/usr/local/share/licenses/pagefind/LICENSE \
    mkdir -p public/docs && \
    if PAGEFIND_BINARY=/usr/local/bin/pagefind \
       PAGEFIND_LICENSE=/usr/local/share/licenses/pagefind/LICENSE \
       bundle exec ruby docs/help/build.rb; then \
      :; \
    else \
      rm -rf public/docs && \
      mkdir -p public/docs && \
      echo 'WARNING: Documentation build failed; check documentation CI' >&2; \
    fi

FROM rubybase

# Copy assets and source in order of stability so frequent Ruby edits only
# rebuild and push small layers at the end of the image.

# 1. Static public/ files (includes loomio-website on loomio.com).
COPY public ./public

# 2. Built help site and raw docs/help markdown (HelpManualIndex reads docs/help
#    at runtime).
COPY --from=docsbuild /loomio/public/docs /loomio/public/docs
COPY docs/help ./docs/help

# 3. Single immutable staging copy of Vite assets. docker_start.sh syncs this
#    into /loomio/public/client3 on startup while preserving old hashed files.
#    /loomio/public/vue and /loomio/public/docs-screenshots symlink to client3.
COPY --from=nodebuild /build/public/vue /loomio/vue-build
RUN mkdir -p /loomio/public/client3 && \
    ln -sfn client3 /loomio/public/vue && \
    ln -sfn client3/docs-screenshots /loomio/public/docs-screenshots

# 4. Rarely changing sidecar source, eager-loaded test helper, and config.
COPY hotcell ./hotcell
RUN chmod -R go-w /loomio/hotcell
COPY test/reset_database_helper.rb ./test/reset_database_helper.rb
COPY config ./config

# 5. Fast-changing Rails application source.
COPY bin ./bin
COPY script ./script
COPY db ./db
COPY lib ./lib
COPY app ./app
COPY .irbrc config.ru Rakefile docker_start.sh LICENSE.txt ./

# Precompile Bootsnap cache for app/ and lib/ now that application code exists.
RUN bundle exec bootsnap precompile app/ lib/

# Compile Propshaft assets into the image. Production does not serve assets
# dynamically, so the manifest and digested files must exist at build time.
RUN DATABASE_URL=postgresql://localhost/loomio_build \
    SECRET_KEY_BASE_DUMMY=1 \
    bundle exec rails assets:precompile

EXPOSE 80

CMD ["/loomio/docker_start.sh"]
