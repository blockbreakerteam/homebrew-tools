class BlockBreaker < Formula
  desc "Block breaker game engine library and CLI tool"
  homepage "https://block-breaker-game.com"
  url "https://github.com/blockbreakerteam/block-breaker-lua/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
  license "MIT"

  depends_on "lua"

  def install
    (lib/"lua"/"5.4").install "src/block-breaker.lua"
  end

  test do
    system "lua", "-e", "require('block-breaker')"
  end
end
