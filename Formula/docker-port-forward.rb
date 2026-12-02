class DockerPortForward < Formula
  desc "Forward local ports to running Docker containers or Compose services"
  homepage "https://github.com/dokku/docker-port-forward"

  version "0.8.0"

  if Hardware::CPU.intel?
    url "https://github.com/dokku/docker-port-forward/releases/download/v#{version}/docker-port-forward-darwin-amd64"
    sha256 "fb48a18f831060693731418cf8611cff2250dab38db0a1b0b8530db934281b06"
  else
    url "https://github.com/dokku/docker-port-forward/releases/download/v#{version}/docker-port-forward-darwin-arm64"
    sha256 "c8b8479184e265d6e1dcbffc01e9409a5dff2b444e6f8fafded465349f15d9f2"
  end

  license "MIT"

  def install
    arch = Hardware::CPU.intel? ? "amd64" : "arm64"

    bin.install "docker-port-forward-darwin-#{arch}" => "docker-port-forward"
    (prefix/"lib/docker/cli-plugins").install_symlink bin/"docker-port-forward" => "docker-pf"
  end

  test do
    system bin/"docker-port-forward", "--help"
    assert_path_exists prefix/"lib/docker/cli-plugins/docker-pf"
  end
end
