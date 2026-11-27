cask "bassdrive-radio" do
  version "0.3.0"
  sha256 "856ef9dceefd3b2cc479f78cf717e7586624f29c44ba61e19d11376fd34eb0f0"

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
