class Specli < Formula
  desc "Browser viewer/editor for spec-driven design artifacts"
  homepage "https://spec.li"
  version "0.9.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.9.3/specli_v0.9.3_darwin_arm64.tar.gz"
      sha256 "24489ac4ba60f6ec2448b46608b4560268cd69f429a54f3335c10613b5a151d4"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.9.3/specli_v0.9.3_darwin_amd64.tar.gz"
      sha256 "bee1f23e3201eb19f31a75d87271b0544fee683359332947e9d69142189c0030"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.9.3/specli_v0.9.3_linux_arm64.tar.gz"
      sha256 "744ba6da2e8ab36f42479dab7acb1f1424764f74e8e811413a2b58e2736fc3a7"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.9.3/specli_v0.9.3_linux_amd64.tar.gz"
      sha256 "22fa9e51d104926ee2bb688bb06beedf1c0e23a9c551297d8ceaee3608355cd5"
    end
  end

  def install
    bin.install "specli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/specli --version")
  end
end
