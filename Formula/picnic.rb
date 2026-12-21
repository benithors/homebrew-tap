class Picnic < Formula
  desc "Tiny macOS menu bar app for fast screenshots"
  homepage "https://github.com/benithors/picnic"
  url "https://github.com/benithors/picnic/archive/refs/tags/v0.0.2.tar.gz"
  sha256 "3f460ee80fb269cd3fdb0d67ba78c608941f53d837758d442cc41ec8db3b63f1"
  head "https://github.com/benithors/picnic.git", branch: "main"

  depends_on :macos
  depends_on :xcode => ["15.0", :build]

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/Picnic" => "picnic"
  end

  test do
    system "#{bin}/picnic", "--help"
  end
end
