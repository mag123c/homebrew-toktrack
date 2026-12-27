class Toktrack < Formula
  desc "Ultra-fast token & cost tracker for AI CLIs (Claude, Codex, Gemini, Qwen, OpenCode, PI Agent)"
  homepage "https://github.com/mag123c/toktrack"
  version "2.23.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.23.1/toktrack-darwin-arm64.tar.gz"
      sha256 "dbc97a5d434b141eff4c870000b23f0123b9a9e4e62134c7c6f0937fb7713af3"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.23.1/toktrack-darwin-x64.tar.gz"
      sha256 "a05d45966144f51900028616dda66ec4dff8c85617f8fa351ff3602b758604eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.23.1/toktrack-linux-arm64.tar.gz"
      sha256 "a96de201d25edcdbc266c6178d4de9d17ffaf8cf1c66005074c9bcf6005f6c01"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.23.1/toktrack-linux-x64.tar.gz"
      sha256 "900ff95e86f31baef0a4cba381737b01b23766e6c99e4f29282badeb5e348e11"
    end
  end

  def install
    bin.install "toktrack"
  end

  test do
    assert_match "toktrack", shell_output("#{bin}/toktrack --version")
  end
end
