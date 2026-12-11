cask "nursery-view" do
  version "0.1.0"
  sha256 "db522cd2d9bee952fd89484f4efa222c838a5b7aa37b0d2e965a0499618d5050"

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

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/Nursery View.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.ee-local.Nursery View.plist",
  ]
end
