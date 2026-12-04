# typed: false
# frozen_string_literal: true

class Prb < Formula
  desc "Probo CLI"
  homepage "https://github.com/getprobo/probo"
  version "0.279.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.279.1/prb_Darwin_arm64.tar.gz"
      sha256 "6a6639a4a75a29dc9e523028b3699c3086ae91a2f870e6aa82fe2ee2d1e846bd"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.279.1/prb_Darwin_x86_64.tar.gz"
      sha256 "a1e7a006b5c18290815e91d65b798d1974db13c1e6a9914576f3edd67e89aa2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.279.1/prb_Linux_arm64.tar.gz"
      sha256 "2b0ece63cb19f438e0d2a44e4161b6837cd54b8407ee585e0a59d45ea9753c80"
    end
    on_intel do
      url "https://github.com/getprobo/probo/releases/download/prb/v0.279.1/prb_Linux_x86_64.tar.gz"
      sha256 "734ab540055640d54e83322e016d65ff100db0e15f8b1c70c1bc16052a3cfbb5"
    end
  end

  def install
    bin.install "prb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prb --version")
  end
end
