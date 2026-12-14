cask "bassdrive-radio" do
  version "0.8.2"
  sha256 "c69e18e1884a863db014ddd029ed368a2fb5f5bdd6628797f9757db991b13f49"

  url "https://github.com/v3rm0n/bassdrive-app/releases/download/v#{version}/Bassdrive-Radio-macOS.dmg"
  name "Bassdrive Radio"
  desc "Stream Bassdrive 24/7 Drum & Bass radio and archived shows"
  homepage "https://github.com/v3rm0n/bassdrive-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Bassdrive Radio.app"

  zap trash: [
    "~/Library/Application Support/io.maido.bassdrive",
    "~/Library/Caches/io.maido.bassdrive",
    "~/Library/Containers/io.maido.bassdrive",
    "~/Library/Preferences/io.maido.bassdrive.plist",
  ]
end
