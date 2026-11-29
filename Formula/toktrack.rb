class Toktrack < Formula
  desc "Ultra-fast token & cost tracker for AI CLIs (Claude, Codex, Gemini, Qwen, OpenCode, PI Agent)"
  homepage "https://github.com/mag123c/toktrack"
  version "2.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.19.0/toktrack-darwin-arm64.tar.gz"
      sha256 "d8d9cca4f2808131b50650b3db4c88ffd8d974b56bf7643644eb4ded15a6a4b4"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.19.0/toktrack-darwin-x64.tar.gz"
      sha256 "22e4a530705ab63ea7b30de25dccc8ea82ac3d570d2fbcced689e4a948ab444c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.19.0/toktrack-linux-arm64.tar.gz"
      sha256 "d68853de3be64b76861579670fba0e262fdac50eeb97579ead6efb650fa4a07f"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.19.0/toktrack-linux-x64.tar.gz"
      sha256 "2a040f6b83ba1cc792387e57d3fbee7484aece90140801e9fb65d9ff61867e9f"
    end
  end

  def install
    bin.install "toktrack"
  end

  test do
    assert_match "toktrack", shell_output("#{bin}/toktrack --version")
  end
end
