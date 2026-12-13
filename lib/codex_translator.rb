# frozen_string_literal: true

require "json"
require "open3"
require "tempfile"

# Sends a translation prompt to the configured CLI translator (agy by default,
# or codex via DOCS_TRANSLATOR_PROVIDER=codex) and returns the model's reply.
# The app string and user manual translators share it, so both use the same
# model: DOCS_TRANSLATOR_MODEL and DOCS_TRANSLATOR_EFFORT override the
# defaults for either. Plain Ruby, so the documentation tools can use it
# without booting Rails.
module CodexTranslator
  PROVIDER = "agy"
  AGY_MODEL = "gemini-4-neon-low"
  CODEX_MODEL = "gpt-6.1-sol"
  EFFORT = "low"
  ROOT = File.expand_path("..", __dir__)

  def self.provider
    ENV.fetch("DOCS_TRANSLATOR_PROVIDER", PROVIDER)
  end

  def self.model
    default_model = provider == "codex" ? CODEX_MODEL : AGY_MODEL
    ENV.fetch("DOCS_TRANSLATOR_MODEL", default_model)
  end

  def self.call(prompt)
    return call_codex(prompt) if provider == "codex"

    call_agy(prompt)
  end

  def self.call_agy(prompt)
    effort = ENV.fetch("DOCS_TRANSLATOR_EFFORT", EFFORT)
    arguments = [
      "--model", model,
      "--effort", effort,
      "--disable-slash-commands",
      "--output-format", "json",
      "--print=#{prompt}"
    ]
    stdout, stderr, status = Open3.capture3("agy", *arguments, chdir: ROOT)
    raise "agy failed (exit #{status.exitstatus}): #{(stderr.empty? ? stdout : stderr).lines.last(20).join}" unless status.success?

    json_line = stdout.lines.reverse.find { |line| line.strip.start_with?("{") }
    raise "agy returned no JSON envelope:\n#{stdout.lines.last(20).join}" unless json_line

    payload = JSON.parse(json_line)
    raise "agy returned status #{payload["status"]}: #{payload["error"]}" unless payload["status"] == "SUCCESS"

    payload.fetch("response").to_s
  end

  def self.call_codex(prompt)
    Tempfile.create(["translation", ".json"]) do |output|
      arguments = [
        "exec",
        "-m", model,
        "-c", %(model_reasoning_effort="#{ENV.fetch("DOCS_TRANSLATOR_EFFORT", EFFORT)}"),
        "-s", "read-only", "--ephemeral", "--skip-git-repo-check",
        "-C", ROOT,
        "-o", output.path, "-"
      ]
      log, status = Open3.capture2e("codex", *arguments, stdin_data: prompt)
      raise "codex exec failed:\n#{log.lines.last(20).join}" unless status.success?

      File.read(output.path)
    end
  end
end
