class DockerRunExport < Formula
  desc "Export docker run flags to various formats"
  homepage "https://github.com/dokku/docker-run-export"

  if Hardware::CPU.intel?
    url "https://github.com/dokku/docker-run-export/releases/download/v0.6.0/docker-run-export-darwin-amd64"
    sha256 "df3e21d236d697d97407f33ada165c0552babd63c7716ea59d505b6306bc5fdf"
  else
    url "https://github.com/dokku/docker-run-export/releases/download/v0.6.0/docker-run-export-darwin-arm64"
    sha256 "a8e0265c211bdc961c202a1f28db078b04988cad42163b2a3fa5c5c4b0c3d375"
  end

  license "MIT"

  def install
    arch = Hardware::CPU.intel? ? "amd64" : "arm64"

    bin.install "docker-run-export-darwin-#{arch}" => "docker-run-export"
    (prefix/"lib/docker/cli-plugins").install_symlink bin/"docker-run-export" => "docker-dre"
  end

  test do
    system bin/"docker-run-export", "version"
    assert_path_exists prefix/"lib/docker/cli-plugins/docker-dre"
  end
end
