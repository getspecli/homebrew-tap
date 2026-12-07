class Specli < Formula
  desc "Browser viewer/editor for spec-driven design artifacts"
  homepage "https://spec.li"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.9.0/specli_v0.9.0_darwin_arm64.tar.gz"
      sha256 "a966aa01c4be0688315ac6786abf47b40fc4785c4c483610373788225b3bc848"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.9.0/specli_v0.9.0_darwin_amd64.tar.gz"
      sha256 "235df009e8101ec271b0d00281a4fe55659ed0a192c38f9449db1b1d3598c09e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.9.0/specli_v0.9.0_linux_arm64.tar.gz"
      sha256 "fad7a12495a9dee4119d4d94f85359c81f976f6c17a6208ac4f1fb9f9915857f"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.9.0/specli_v0.9.0_linux_amd64.tar.gz"
      sha256 "f51aeecb6500e4aa2951a1b634e181d4d539c8a705f6efbc00c172bb64c3fd48"
    end
  end

  def install
    bin.install "specli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/specli --version")
  end
end
