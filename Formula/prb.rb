# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.284.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.284.0/prb_Darwin_arm64.tar.gz"
      sha256 "149e2c5d542642be53da0196cdc772efbf09620f68ce70c6a94d306344abc842"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.284.0/prb_Darwin_x86_64.tar.gz"
      sha256 "c35e99d2f7db308e18d40bb11f01ef4c523d6b202739706e4c157502410b853d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.284.0/prb_Linux_arm64.tar.gz"
      sha256 "6644b27830b454f0bd130a08372ca79b7bf403ec4110f359b29d39696a296a1f"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.284.0/prb_Linux_x86_64.tar.gz"
      sha256 "958ab870087720ac02b580a86251cf2b96aac9a6ade3a823bd02c409e4458268"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
