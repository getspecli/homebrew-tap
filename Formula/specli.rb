class Specli < Formula
  desc "Browser viewer/editor for spec-driven design artifacts"
  homepage "https://spec.li"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.8.1/specli_v0.8.1_darwin_arm64.tar.gz"
      sha256 "385d91c38b9613e3f19cf313769f67daf0b32fd73c4b412afdc349094ad05175"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.8.1/specli_v0.8.1_darwin_amd64.tar.gz"
      sha256 "734f77982303bc990442eb3b6d2182b78e7db7eb28e2286db8ebb0e124e81519"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.8.1/specli_v0.8.1_linux_arm64.tar.gz"
      sha256 "0afc8e8da1701a52b9b798fe8186f6442d32c8a042a0c3ee58c25a03766c4d6a"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.8.1/specli_v0.8.1_linux_amd64.tar.gz"
      sha256 "19f2187e998b3ba70f3c4696a55b2e08f4a040a3dd85a085e27e756a6b23e6fc"
    end
  end

  def install
    bin.install "specli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/specli --version")
  end
end
