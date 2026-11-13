class Toktrack < Formula
  desc "Ultra-fast token & cost tracker for AI CLIs (Claude, Codex, Gemini, Qwen, OpenCode, PI Agent)"
  homepage "https://github.com/mag123c/toktrack"
  version "2.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.18.0/toktrack-darwin-arm64.tar.gz"
      sha256 "2ffe457d92b625cd594e2a66e0c479a091155753e941b993dfdf3d01e375489d"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.18.0/toktrack-darwin-x64.tar.gz"
      sha256 "42c92e1f24a9cda16c01778aa4f4de6742171d943d7ad9c83126062ff24ba1a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.18.0/toktrack-linux-arm64.tar.gz"
      sha256 "d2050d769fc624c0e541906f66595a9d2f5f4bf6fb2b731914fa192699223648"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.18.0/toktrack-linux-x64.tar.gz"
      sha256 "7ca695be6191f0b6233ad3a6c6518950b2f1f5905b962cc682e5031ad564b83e"
    end
  end

  def install
    bin.install "toktrack"
  end

  test do
    assert_match "toktrack", shell_output("#{bin}/toktrack --version")
  end
end
