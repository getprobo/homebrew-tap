# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.290.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.290.1/prb_Darwin_arm64.tar.gz"
      sha256 "3940605b438bedcbc888c619003fd3718d812ad7e6cd647ac5e3c4390e99d9ee"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.290.1/prb_Darwin_x86_64.tar.gz"
      sha256 "1a4ac826dd961ad972954d3d5d7bcd7c53850fefc433f89f925dd41eefe09060"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.290.1/prb_Linux_arm64.tar.gz"
      sha256 "b3a2b503f58be3edbd007ed44b348176cb0e259650e51c5bdb3da064e4dadb4a"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.290.1/prb_Linux_x86_64.tar.gz"
      sha256 "b66b93205c7a868348e36ac45c9072fccdc738ffbf234e274cfabe0a1f8a1de1"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
