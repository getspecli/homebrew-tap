class Specli < Formula
  desc "Browser viewer/editor for spec-driven design artifacts"
  homepage "https://spec.li"
  version "0.9.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.9.4/specli_v0.9.4_darwin_arm64.tar.gz"
      sha256 "d3fb5534dce531fce3a978ca35217cd3ef45c2d38930a79fec555773d33df57a"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.9.4/specli_v0.9.4_darwin_amd64.tar.gz"
      sha256 "34d161491d044483d56740c8ee145d699f4121913b29d0d3b064cd5356ee7f94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.9.4/specli_v0.9.4_linux_arm64.tar.gz"
      sha256 "8571ece619d589b447697bf8d8ae3ce9bda2730fc51095865d60c365b1b3673c"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.9.4/specli_v0.9.4_linux_amd64.tar.gz"
      sha256 "3fa0f1be8482b774fe49091cdd577346bde126ffa4b4257eed93ead1953180ad"
    end
  end

  def install
    bin.install "specli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/specli --version")
  end
end
