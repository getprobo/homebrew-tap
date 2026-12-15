# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.287.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.287.0/prb_Darwin_arm64.tar.gz"
      sha256 "e3b2e199f2260e51b5780fe01d23df14e19113f684405f4a39dc8103dd870fbc"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.287.0/prb_Darwin_x86_64.tar.gz"
      sha256 "508b48d37fba81a4ae6ea1aaaf6e4a34fbb6f2cfbf4b0837eaa74f07fd3705ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.287.0/prb_Linux_arm64.tar.gz"
      sha256 "2a875e059a960565a7dbc71c62286081a68d73a6d66eade5187f4f6437aa2ec3"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.287.0/prb_Linux_x86_64.tar.gz"
      sha256 "f2dcd7ba2addd424d9302003534b7cc8737328abd67a7874e2d5a4cbd418ef41"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
