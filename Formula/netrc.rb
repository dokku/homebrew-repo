class Netrc < Formula
  desc "Manage credentials in .netrc files"
  homepage "https://github.com/dokku/netrc"

  if Hardware::CPU.intel?
    url "https://github.com/dokku/netrc/releases/download/v0.12.0/netrc-darwin-amd64"
    sha256 "cb0e4f9ef2410058e4ba54f1eedeb6fb53c98805c5661638a8782b404650f63b"
  else
    url "https://github.com/dokku/netrc/releases/download/v0.12.0/netrc-darwin-arm64"
    sha256 "6f518f782a72335409367e4d51c4ee3b6a15e617a192e049300c55fa7394e5b3"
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
