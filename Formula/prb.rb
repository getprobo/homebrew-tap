# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.289.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.289.0/prb_Darwin_arm64.tar.gz"
      sha256 "417c8179d3bd3bb6917dc4cd32322dcb760d872594fa2b7427eb9a02fe66cf49"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.289.0/prb_Darwin_x86_64.tar.gz"
      sha256 "54a9d4da6336e49fdac78ac9b86b0b29f037c9acea9629e71053d8644b6bd227"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.289.0/prb_Linux_arm64.tar.gz"
      sha256 "968f9e1bf04be52ed401fa440c1afc15c17322791de3100381d5fd5ea7aec7db"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.289.0/prb_Linux_x86_64.tar.gz"
      sha256 "7d8d786ae287bda808f0189843582f8da26a4cc7a6f6c3d82a58d6f7c11c7a92"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
