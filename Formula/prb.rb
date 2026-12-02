# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.278.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.278.0/prb_Darwin_arm64.tar.gz"
      sha256 "d6691d643b98299e355b5483e55ac356bcb9cb3149b15aef14e41e3715bca1be"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.278.0/prb_Darwin_x86_64.tar.gz"
      sha256 "96c739672f44e94674b13e7d61e0854ebe3a5812c743fec2d701abc6b717ff73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.278.0/prb_Linux_arm64.tar.gz"
      sha256 "bb8a613b9318e034b7cbb6c613fe77693c27c1bb35739e2b864a069244f37d48"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.278.0/prb_Linux_x86_64.tar.gz"
      sha256 "3cbd43fea6e08fb87c8dc766b5ef123662f0a10e21c069524912397705fbca2d"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
