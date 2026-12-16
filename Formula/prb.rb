# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.288.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.288.0/prb_Darwin_arm64.tar.gz"
      sha256 "2b9864089b7e336e3d5a63c8bab88bebc768ac24733f5e0f5d20f3c452371b59"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.288.0/prb_Darwin_x86_64.tar.gz"
      sha256 "c79788ddc3625edae3b4d73b2b89fc20806232361364993a99b4b3a4fef53e2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.288.0/prb_Linux_arm64.tar.gz"
      sha256 "d93619e407cb0335a09a0e97fc02f4bc36bbe8ee72cbe17e028d34f3fade8b2b"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.288.0/prb_Linux_x86_64.tar.gz"
      sha256 "6551ab00cce4d3e92217fb08864f52c8a7c7ba02278cade1fd4972367909a7ea"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
