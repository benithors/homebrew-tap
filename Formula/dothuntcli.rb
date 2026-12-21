class Dothuntcli < Formula
  desc "CLI for checking best-effort domain availability"
  homepage "https://github.com/benithors/dothuntcli"
  url "https://github.com/benithors/dothuntcli/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "26520b3f002f7abdee7f718bf4d20bb567cc3f29deb6f950e9f0ae070a9cbed4"
  version "0.1.1"
  head "https://github.com/benithors/dothuntcli.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/dothuntcli"
  end

  test do
    assert_match "Find available domain names", shell_output("#{bin}/dothuntcli --help")
  end
end
