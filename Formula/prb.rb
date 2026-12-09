# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.282.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.282.0/prb_Darwin_arm64.tar.gz"
      sha256 "dc8a9d8115903eeaf48acb50298f8e34dc1e651f759b90c4f37bfe0562a1f534"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.282.0/prb_Darwin_x86_64.tar.gz"
      sha256 "17bc74f85f889b6ba4d36361d6a0c57389246c47ac59bf9408ced29f671753e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.282.0/prb_Linux_arm64.tar.gz"
      sha256 "5158e2dd3005e8de4f93af2032fc345225dc054e17b6ac922eba5c58c6e55234"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.282.0/prb_Linux_x86_64.tar.gz"
      sha256 "f43c5c86a6a60e701956ca43d2b329ee73f3e8b0162044774c6429787016ecdd"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
