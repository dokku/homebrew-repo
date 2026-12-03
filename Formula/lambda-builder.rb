class LambdaBuilder < Formula
  desc "Tool for building lambda function images or zips via Docker"
  homepage "https://github.com/dokku/lambda-builder"

  if Hardware::CPU.intel?
    url "https://github.com/dokku/lambda-builder/releases/download/v0.10.0/lambda-builder-darwin-amd64"
    sha256 "8e1ed133808b0204b79fae38a8c6d60a7a1b6dafde305c531742214ba3da3e68"
  else
    url "https://github.com/dokku/lambda-builder/releases/download/v0.10.0/lambda-builder-darwin-arm64"
    sha256 "44f74b88b47e484dabf0ad07adb9b3192ed7b730da72291f091f719c424588a8"
  end

  license "MIT"

  def install
    arch = Hardware::CPU.intel? ? "amd64" : "arm64"

    bin.install "lambda-builder-darwin-#{arch}" => "lambda-builder"
  end

  test do
    system bin/"lambda-builder", "version"
  end
end
