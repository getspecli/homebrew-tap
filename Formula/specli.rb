class Specli < Formula
  desc "Browser viewer/editor for spec-driven design artifacts"
  homepage "https://spec.li"
  version "0.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.9.2/specli_v0.9.2_darwin_arm64.tar.gz"
      sha256 "f89bf9e34e77320ab2777473acabc5124c4ebffd583d63852eba02635f76d4a8"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.9.2/specli_v0.9.2_darwin_amd64.tar.gz"
      sha256 "7b234f334bc20d6d8ce11ea7d1f8eacc687bffc9be341ad7d09fcb2bf98883bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.9.2/specli_v0.9.2_linux_arm64.tar.gz"
      sha256 "45fe2d16a4658ba1f9040d47479f40d4327bbfcca0ca52622c510ea8288c3f44"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.9.2/specli_v0.9.2_linux_amd64.tar.gz"
      sha256 "4534f7ec7cf2177b57065a48c2bdbddd191ef981b5acb1673738efa5422c81a5"
    end
  end

  def install
    bin.install "specli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/specli --version")
  end
end
