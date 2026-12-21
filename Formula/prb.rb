# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.290.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.290.0/prb_Darwin_arm64.tar.gz"
      sha256 "979ab94ff450d13ff9a2583a15a5e401b11adbc79e09513573acf495adac733c"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.290.0/prb_Darwin_x86_64.tar.gz"
      sha256 "29e8555a153b269a6b421790cf2ee7eea7acae1e685aae131984eedb355fc56c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.290.0/prb_Linux_arm64.tar.gz"
      sha256 "0ab85f55165410369fc36caac5957ba803b781d3f0398d45f52e556c27113c4b"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.290.0/prb_Linux_x86_64.tar.gz"
      sha256 "83042a60c7164532901a033b27ef5b8e8cf0eb1bb0f2a5ece0d6c939aab64936"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
