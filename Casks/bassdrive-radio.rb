cask "bassdrive-radio" do
  version "0.8.4,18"
  sha256 "235abac6f052e109049e7403b440339fc9482685c0703076b62f964bb50719b1"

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
