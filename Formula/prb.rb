# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.281.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.281.0/prb_Darwin_arm64.tar.gz"
      sha256 "bdac3821cb5358c1c5d7154a01f64eff5db27b6820d461f592fa7657a4c5e389"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.281.0/prb_Darwin_x86_64.tar.gz"
      sha256 "7a6a919aebfbfb94d1bbc4567feeb4eb6b357a898aad18998df35b9c5fbf77fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.281.0/prb_Linux_arm64.tar.gz"
      sha256 "70e1486bb1afbd49f8c5747c418b69b9676b15afe180e1408b5c0ba4c0e677ab"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.281.0/prb_Linux_x86_64.tar.gz"
      sha256 "70af2eca79a8246e560566efc587e097d5c4bceaa42300739c42d5b58fe7b18a"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
