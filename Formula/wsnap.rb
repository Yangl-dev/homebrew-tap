class Wsnap < Formula
  desc "Save and restore your Mac's window layout across desktops and displays"
  homepage "https://github.com/Yangl-dev/WindowSnapshot"
  url "https://github.com/Yangl-dev/WindowSnapshot/releases/download/v0.2.1/wsnap-0.2.1.tar.gz"
  sha256 "c566ff2b2940447a460bbfe00381fbe5cfb4cdc19d369267f326a93e337ab6ac"
  license "MIT"
  head "https://github.com/Yangl-dev/WindowSnapshot.git", branch: "main"

  depends_on macos: :ventura

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/wsnap"
  end

  def caveats
    <<~EOS
      Run `wsnap doctor` first. It shows which permissions wsnap still needs
      (Accessibility for your terminal app, Automation for Chrome and Safari).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wsnap version")
  end
end
