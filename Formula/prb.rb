# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.279.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.279.0/prb_Darwin_arm64.tar.gz"
      sha256 "6637cb2275ccb04c3631174304354ed828ad9d581de848b545674b0741795088"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.279.0/prb_Darwin_x86_64.tar.gz"
      sha256 "3a4a3f453b824057390fd9072123a8b5afbedba4a83fb6837c8aa2d2bf028dbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.279.0/prb_Linux_arm64.tar.gz"
      sha256 "87605c8fd09ddc06dfef2bf1b8a56a8da4a90a19c6590e41760b45972db51abc"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.279.0/prb_Linux_x86_64.tar.gz"
      sha256 "d45b1c2b26d25e7b6537217cfc13604d4a8a0fb647b5e1fde5b34fceb062464d"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
