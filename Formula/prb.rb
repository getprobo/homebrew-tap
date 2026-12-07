# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.280.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.280.0/prb_Darwin_arm64.tar.gz"
      sha256 "72d6068dbf12261dd9b1fcaba5dc04ce6b3b59c51399ec99f287ef139a3cd209"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.280.0/prb_Darwin_x86_64.tar.gz"
      sha256 "3ea35101975da4681d6aeef970079fa81a176d25c2f5d85400f92536f8d793c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.280.0/prb_Linux_arm64.tar.gz"
      sha256 "2906ba7b4a1a700bcd926240272c05178af769dfec7b9e9b0f0a15cb7837c418"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.280.0/prb_Linux_x86_64.tar.gz"
      sha256 "cfc175ef7f6544f6c39c459cfeb6e9eb9e701a642c0d5114cbda2cf1f5e5bc28"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
