class Netrc < Formula
  desc "Manage credentials in .netrc files"
  homepage "https://github.com/dokku/netrc"

  if Hardware::CPU.intel?
    url "https://github.com/dokku/netrc/releases/download/v0.13.1/netrc-darwin-amd64"
    sha256 "2557d0388c0332febe7ba120ae1e5531da78d48e19181ad1cb1e9b8be1c70d3a"
  else
    url "https://github.com/dokku/netrc/releases/download/v0.13.1/netrc-darwin-arm64"
    sha256 "7be6df83a84b2afbb4891e1288dfde757d14be5c7f16c878d3b0b0f03ad8622e"
  end

  license "MIT"

  def install
    arch = Hardware::CPU.intel? ? "amd64" : "arm64"

    bin.install "netrc-darwin-#{arch}" => "netrc"
  end

  test do
    system bin/"netrc", "version"
  end
end
