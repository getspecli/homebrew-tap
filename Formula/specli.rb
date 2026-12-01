class Specli < Formula
  desc "Browser viewer/editor for spec-driven design artifacts"
  homepage "https://spec.li"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.7.0/specli_v0.7.0_darwin_arm64.tar.gz"
      sha256 "2d858c5183a3d41be2729b416658b9c87c42c5e2da2ba7e6fbcb427c55e5d511"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.7.0/specli_v0.7.0_darwin_amd64.tar.gz"
      sha256 "c8cb00771904454f6bb4575122c77f330f4e4f9b63134b021074a9065fce6a9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.7.0/specli_v0.7.0_linux_arm64.tar.gz"
      sha256 "4a81f66aa4221a71aed5f0d6921c774fecd16d97e557e6e346d04c4ba6bffb05"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.7.0/specli_v0.7.0_linux_amd64.tar.gz"
      sha256 "bce210327a2c3ddf45e9100de0977fdd5b2d9a79bc9b07b3661ed3e0eb22ec32"
    end
  end

  def install
    bin.install "specli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/specli --version")
  end
end
