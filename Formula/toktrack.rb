class Toktrack < Formula
  desc "Ultra-fast token & cost tracker for AI CLIs (Claude, Codex, Gemini, Qwen, OpenCode, PI Agent)"
  homepage "https://github.com/mag123c/toktrack"
  version "2.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.24.0/toktrack-darwin-arm64.tar.gz"
      sha256 "4331e19561fe33a27ff46e340b72a25f45c4ba4b469c27bc6614031dec7d0044"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.24.0/toktrack-darwin-x64.tar.gz"
      sha256 "f0b5f7f757ebb115d956f8e1d9c70c957b0ffa5c98d8c5ea613ec6b301dd2593"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.24.0/toktrack-linux-arm64.tar.gz"
      sha256 "c7654a23ecd7bbb1be405a69306e9c6280c100a5dbc4f975c3019bc1dff74f40"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.24.0/toktrack-linux-x64.tar.gz"
      sha256 "3540b77079848c127d0a411384189169f8aa1872637c9e3c7a00b47547ce305e"
    end
  end

  def install
    bin.install "toktrack"
  end

  test do
    assert_match "toktrack", shell_output("#{bin}/toktrack --version")
  end
end
