class Toktrack < Formula
  desc "Ultra-fast token & cost tracker for AI CLIs (Claude, Codex, Gemini, Qwen, OpenCode, PI Agent)"
  homepage "https://github.com/mag123c/toktrack"
  version "2.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.23.0/toktrack-darwin-arm64.tar.gz"
      sha256 "153f4d4943f83417ec32c608af41b61b1406f39fa0f2370e558b06fcf015dbbf"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.23.0/toktrack-darwin-x64.tar.gz"
      sha256 "6c512c1da58f4009d070e36857898a30202c9b398209342b140046ac174b7535"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mag123c/toktrack/releases/download/v2.23.0/toktrack-linux-arm64.tar.gz"
      sha256 "80d281daa63a4c25c1756437e7ef741639fbcb8f7c0cd5c7b6856e769f3b41b9"
    end
    on_intel do
      url "https://github.com/mag123c/toktrack/releases/download/v2.23.0/toktrack-linux-x64.tar.gz"
      sha256 "0eba482f732d4bf9fca1ae179f6a11e362f72bb9d397f13fdfa5ab2ebab51c65"
    end
  end

  def install
    bin.install "toktrack"
  end

  test do
    assert_match "toktrack", shell_output("#{bin}/toktrack --version")
  end
end
