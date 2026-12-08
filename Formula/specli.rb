class Specli < Formula
  desc "Browser viewer/editor for spec-driven design artifacts"
  homepage "https://spec.li"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.9.1/specli_v0.9.1_darwin_arm64.tar.gz"
      sha256 "8db53d7ca138199201aaad4ba8692a308559003533e42b53e7648cefd967892d"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.9.1/specli_v0.9.1_darwin_amd64.tar.gz"
      sha256 "6b5a9343a3ceab2c068e6e0dee245b72ccab78096675ebffe8e1794857e25b97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getspecli/specli/releases/download/v0.9.1/specli_v0.9.1_linux_arm64.tar.gz"
      sha256 "fb9893a98ddbda105f68a6941243aacaa16cefbdf70c07274e50613c315c6ddb"
    end
    on_intel do
      url "https://github.com/getspecli/specli/releases/download/v0.9.1/specli_v0.9.1_linux_amd64.tar.gz"
      sha256 "2fe3afb9b8b781e5b33bcdc932ffe735a9f297ba95869a98b78153d217dec44a"
    end
  end

  def install
    bin.install "specli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/specli --version")
  end
end
