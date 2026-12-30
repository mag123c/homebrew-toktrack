class Toktrack < Formula
  desc "Ultra-fast token & cost tracker for AI CLIs (Claude, Codex, Gemini, Qwen, OpenCode, PI Agent)"
  homepage "https://github.com/mag123c/toktrack"
  version "2.24.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.24.1/toktrack-darwin-arm64.tar.gz"
      sha256 "4665fd96ff08e5997281bb3afb61278d1962c2e67c568fec9115c2385b131d3e"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.24.1/toktrack-darwin-x64.tar.gz"
      sha256 "dd9bbdb289929f22f8148d3a0add59ef2707b288f60919094d7f2e27ee403530"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.24.1/toktrack-linux-arm64.tar.gz"
      sha256 "077fb2a9ed0754ca442bf02ef3cb6eb24cd2d7e7474384bfd6d455a2add5d849"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.24.1/toktrack-linux-x64.tar.gz"
      sha256 "713e8c5c480fd2746beea0b8d32412906bad1fedb29aedec2a4c439f0a46f46c"
    end
  end

  def install
    bin.install "toktrack"
  end

  test do
    assert_match "toktrack", shell_output("#{bin}/toktrack --version")
  end
end
