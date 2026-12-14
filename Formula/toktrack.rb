class Toktrack < Formula
  desc "Ultra-fast token & cost tracker for AI CLIs (Claude, Codex, Gemini, Qwen, OpenCode, PI Agent)"
  homepage "https://github.com/mag123c/toktrack"
  version "2.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.22.0/toktrack-darwin-arm64.tar.gz"
      sha256 "41c57229e7d073fd27c451f150743fbfecbc854d3f32b6970cc1cc63687334b4"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.22.0/toktrack-darwin-x64.tar.gz"
      sha256 "24eb2acde3c4f78be6fe79e4d2f829db4d0ad6c2a5963bacdc9fd0d422ae3bd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.22.0/toktrack-linux-arm64.tar.gz"
      sha256 "bb63ca8d18c54f8b08276eb776ace1cead804d52d7b24210e59fae55370b1137"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.22.0/toktrack-linux-x64.tar.gz"
      sha256 "575168cd84e1be454397c14457b6e41d596446338c94af5bb5c939a399b637f9"
    end
  end

  def install
    bin.install "toktrack"
  end

  test do
    assert_match "toktrack", shell_output("#{bin}/toktrack --version")
  end
end
