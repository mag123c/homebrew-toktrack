class Toktrack < Formula
  desc "Ultra-fast token & cost tracker for AI CLIs (Claude, Codex, Gemini, Qwen, OpenCode, PI Agent)"
  homepage "https://github.com/mag123c/toktrack"
  version "2.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.21.0/toktrack-darwin-arm64.tar.gz"
      sha256 "1388553678bb67d1ff792930ef12353ac5bc9f8cbf8bc440e05c6c7f1b8dfb94"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.21.0/toktrack-darwin-x64.tar.gz"
      sha256 "bd54536528807c35eadddea5bab1ac327d4ef5ce5e94274a04594c6651a72c63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.21.0/toktrack-linux-arm64.tar.gz"
      sha256 "d62f6745ef1c4b177924daf2cbeae6cb07cafb69ce5bf7dd3ced9e0d7bbdf7d5"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.21.0/toktrack-linux-x64.tar.gz"
      sha256 "a0974d66c42994d641535f6f159fee18b627519608a314c00f3bf70441a1d094"
    end
  end

  def install
    bin.install "toktrack"
  end

  test do
    assert_match "toktrack", shell_output("#{bin}/toktrack --version")
  end
end
