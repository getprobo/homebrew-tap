# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.286.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.286.0/prb_Darwin_arm64.tar.gz"
      sha256 "3577e0d963804dfc8cce5f12cad0c8f286acc09acf17cbb7ff3a921273ed7941"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.286.0/prb_Darwin_x86_64.tar.gz"
      sha256 "4d898cecb1ad13af65cc74a59d94e4008fec1492e794c898f18a398432ba97fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.286.0/prb_Linux_arm64.tar.gz"
      sha256 "65042517b9ae1ae17f10df6b37980b78c430de149c422c9da78fe9df3b97cc03"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.286.0/prb_Linux_x86_64.tar.gz"
      sha256 "0ee727f4b8b46ae5f3c154d1115fcdbd3350aeb2c037f6cbf73a3fda0685892b"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
