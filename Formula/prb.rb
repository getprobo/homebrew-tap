# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.285.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.285.0/prb_Darwin_arm64.tar.gz"
      sha256 "f5dd751b0e4e07f95f7f3f9207e73f89fe1c9626316cf01624300387b0495a6f"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.285.0/prb_Darwin_x86_64.tar.gz"
      sha256 "a479c48f72cc17d975e0f09e7b0e6939051808af474c1b96294dff7237d497d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.285.0/prb_Linux_arm64.tar.gz"
      sha256 "2698af07f1a47e78e7a805778f326bb96184c83fa0bec809495299085c14d7e1"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.285.0/prb_Linux_x86_64.tar.gz"
      sha256 "269bc1ff35adfe02710ece33069aa040380061e06b7484e90a450169cf00e1b1"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
