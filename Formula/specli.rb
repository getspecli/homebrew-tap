class Specli < Formula
  desc "Browser viewer/editor for spec-driven design artifacts"
  homepage "https://spec.li"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.8.0/specli_v0.8.0_darwin_arm64.tar.gz"
      sha256 "3c7b753912ae3c24152ad3f89f2586063517a3a163b65079541bd96844384346"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.8.0/specli_v0.8.0_darwin_amd64.tar.gz"
      sha256 "c050a2a462ce288ca9e3e710d63684b5cdefee4e77849d0b19527bf13aa74aa1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.8.0/specli_v0.8.0_linux_arm64.tar.gz"
      sha256 "77a37abd850fd6d5f967fc74c2b73e6fa04d98ed46d3ca24afa887176e0d5445"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.8.0/specli_v0.8.0_linux_amd64.tar.gz"
      sha256 "505d8ad32b21eed16255fe485c1aaa54aacad691ae5f4a59a8b8d434a5a298f9"
    end
  end

  def install
    bin.install "specli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/specli --version")
  end
end
