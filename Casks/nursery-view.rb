cask "nursery-view" do
  version "0.2.0"
  sha256 "bcba09484e140787a8a89f18eb743567c3ae0fa778fa174c626989ba89cffcad"

  url "https://github.com/v3rm0n/nursery-view/releases/download/v#{version}/Nursery-View-macOS-arm64.zip"
  name "Nursery View"
  desc "Always-on-top frameless macOS viewer for Philips Avent Baby Monitor+"
  homepage "https://github.com/v3rm0n/nursery-view"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64

  app "Nursery View.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Nursery View.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.ee-local.Nursery View.plist",
  ]
end
