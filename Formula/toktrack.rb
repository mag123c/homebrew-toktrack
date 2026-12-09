class Toktrack < Formula
  desc "Ultra-fast token & cost tracker for AI CLIs (Claude, Codex, Gemini, Qwen, OpenCode, PI Agent)"
  homepage "https://github.com/mag123c/toktrack"
  version "2.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.20.0/toktrack-darwin-arm64.tar.gz"
      sha256 "06542972fb68bc5a4c375f49ad233c70c73fdcfd88321cc4637c26d0c1808d29"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.20.0/toktrack-darwin-x64.tar.gz"
      sha256 "cdce88a9e42a359884ec79dd42f16272288f918041b49d385a3e66854a0b5290"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.20.0/toktrack-linux-arm64.tar.gz"
      sha256 "548f70c6d13655555580d2a2ee3763aa3645ae2d884ff03b6d2307ace5bb1f84"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.20.0/toktrack-linux-x64.tar.gz"
      sha256 "7d77fca0434a20eb8135da5c3f949a74c7f8464fb5ab1f3f05c4f51ddb700fb7"
    end
  end

  def install
    bin.install "toktrack"
  end

  test do
    assert_match "toktrack", shell_output("#{bin}/toktrack --version")
  end
end
