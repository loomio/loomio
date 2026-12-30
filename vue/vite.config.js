import { defineConfig } from 'vite';
import path from 'path';
import vue from '@vitejs/plugin-vue';
import vuetify from 'vite-plugin-vuetify';
import YAML from 'yaml';
import Components from 'unplugin-vue-components/vite';

import LoomioComponents from './src/components.js';

function loomioYaml() {
  const yamlPattern = /\.ya?ml$/;
  const clientLocalePattern = /\/config\/locales\/client\.[^/]+\.ya?ml$/;
  const railsInterpolationPattern = /%\{([A-Za-z_][A-Za-z0-9_$-]*)\}/g;

  return {
    name: 'loomio:yaml',
    transform(code, id) {
      const filename = id.split('?')[0].replace(/\\/g, '/');

      if (!yamlPattern.test(filename)) {
        return null;
      }

      if (clientLocalePattern.test(filename)) {
        code = code.replace(railsInterpolationPattern, '{$1}');
      }

      return {
        code: `export default ${JSON.stringify(YAML.parse(code))};`,
        map: null,
      };
    },
  };
}

function LoomioVueResolver() {
  return {
    type: "component",
    resolve: (name) => {
      if (LoomioComponents[name]) {
        return { default: name, from: '/src/components/' + LoomioComponents[name] + '.vue' };
      }
    }
  };
}

const railsPort = process.env.PORT || 3000;
const vitePort = Number(process.env.VITE_PORT) || 8080;

export default defineConfig({
  test: {
    environment: 'jsdom',
    pool: 'vmThreads',
    include: ['tests/component/**/*.test.js'],
    server: {
      deps: {inline: ['vuetify']},
    },
  },

  server: {
    warmup: {
      clientFiles: ['./src/app.vue'],
    },
    fs: {
      allow: ['..']
    },
    port: vitePort,
    proxy: {
      '/api': {
        target: `http://localhost:${railsPort}`,
      },
      '/direct_uploads': {
        target: `http://localhost:${railsPort}`,
        changeOrigin: false,
      },
      '/service-worker.js': {
        target: `http://localhost:${railsPort}`,
        changeOrigin: false,
      },
      '/mobile': {
        target: `http://localhost:${railsPort}`,
        changeOrigin: false,
      },
      '/settings/api': {
        target: `http://localhost:${railsPort}`,
        changeOrigin: false,
      },
      '/profile/api_access': {
        target: `http://localhost:${railsPort}`,
        changeOrigin: false,
      },
      '^/(calendar|pie_chart|saml|dev|brand|login_tokens|theme|fonts|files|img|join|invitations|system|rails|slack|oauth|facebook|google|docs|beta|admin|assets|upgrade|pricing|special_pricing|community_applications|417|saml_providers|merge_users|intro|bcorp|bhoy|sidekiq|message-bus|email_actions|contact_messages|css|roboto\\.css|vuetify-layers\\.css)': {
        target: `http://localhost:${railsPort}`,
        changeOrigin: true,
      },
      '/cable': {
        target: `ws://localhost:${railsPort}`,
        ws: true,
      },
      '/collab_server': {
        target: `ws://localhost:${railsPort}`,
        ws: true,
      },
    },
  },

  resolve: {
    alias: [
      { find: /^~/, replacement: '' },
      { find: '@', replacement: path.resolve(__dirname, 'src') },
      // CommonJS dependencies (vue-slicksort) require('vue'), which resolves to
      // the full build with the template compiler. Templates are precompiled,
      // so every import uses the runtime-only build.
      { find: /^vue$/, replacement: 'vue/dist/vue.runtime.esm-bundler.js' },
    ],
    extensions: ['.mjs', '.js', '.ts', '.jsx', '.tsx', '.json', '.vue']
  },

  plugins: [
    vue(),
    vuetify({ autoImport: true }),
    Components({
      directoryAsNamespace: true,
      resolvers: [LoomioVueResolver()],
    }),
    loomioYaml(),
  ],

  // --- IMPORTANT FIX ---
  optimizeDeps: {
    exclude: ['@emotion/is-prop-valid', 'vue-i18n']
  },

  build: {
    // Vite's default baseline starts at Safari 16.4. Loomio still supports
    // iOS 16.3, so transpile syntax that its module parser cannot load.
    target: 'safari16',
    sourcemap: true,
    // Vite owns this directory; generated docs screenshots live separately.
    emptyOutDir: true,
    outDir: '../public/vue',

    // Prevent Vite from treating Playwright HTML reports as entries
    rollupOptions: {
      input: {
        app: path.resolve(__dirname, 'index.html'),
      },
      external: ['@emotion/is-prop-valid']
    }
  },

  experimental: {
    renderBuiltUrl(filename) {
      return '/vue/' + filename;
    }
  }
});
