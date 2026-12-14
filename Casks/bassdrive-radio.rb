cask "bassdrive-radio" do
  version "0.8.3,17"
  sha256 "61dfe5202b01a5b7befbe709692a5badd3b3e8c9338a87021c4981291fb4225c"

  url "https://github.com/v3rm0n/bassdrive-app/releases/download/v#{version.csv.first}/Bassdrive-Radio-macOS.dmg"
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
