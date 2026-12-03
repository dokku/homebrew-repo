class DockerContainerHealthchecker < Formula
  desc "Runs healthchecks against local docker containers"
  homepage "https://github.com/dokku/docker-container-healthchecker"

  if Hardware::CPU.intel?
    url "https://github.com/dokku/docker-container-healthchecker/releases/download/v0.18.0/docker-container-healthchecker-darwin-amd64"
    sha256 "4cea95c9f3c0de813f001ab87005197f958ede6f320c934d47edac19fee26f0e"
  else
    url "https://github.com/dokku/docker-container-healthchecker/releases/download/v0.18.0/docker-container-healthchecker-darwin-arm64"
    sha256 "3b98ea632088dcf9c1073d83751e92442d4dd51588d3971bfcef2e051ce5b107"
  end

  license "BSD-3-Clause"

  def install
    arch = Hardware::CPU.intel? ? "amd64" : "arm64"

    bin.install "docker-container-healthchecker-darwin-#{arch}" => "docker-container-healthchecker"
    (prefix/"lib/docker/cli-plugins").install_symlink bin/"docker-container-healthchecker" => "docker-healthcheck"
  end

  test do
    system bin/"docker-container-healthchecker", "version"
    assert_path_exists prefix/"lib/docker/cli-plugins/docker-healthcheck"
  end
end
