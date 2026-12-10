# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.283.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.283.0/prb_Darwin_arm64.tar.gz"
      sha256 "1708b94569e9f2de3e41cc08ffde47e896372039b5f4da0e6617fa0df7381e8b"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.283.0/prb_Darwin_x86_64.tar.gz"
      sha256 "5f2768d90a0e78e8ee423825241f7958cf38a755b1dc41672c2646d4f4c03026"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.283.0/prb_Linux_arm64.tar.gz"
      sha256 "0592da6b7125f9a5d03c9acac0a95358c1b699718578f492f39ea5cb711b72bb"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.283.0/prb_Linux_x86_64.tar.gz"
      sha256 "8fb5f45af46c7c9f01ae5c9449baeb93ddeda1977c33b876fef18e84552f1452"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
