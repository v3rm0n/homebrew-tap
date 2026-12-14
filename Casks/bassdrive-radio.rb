cask "bassdrive-radio" do
  version "0.8.3"
  sha256 "fc29fc91e1be880e877059bbdd2630d305251aef18ad91e441e42dea80bea095"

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
