cask "lunar" do
  version "7.0.0b44"
  sha256 "fb25df414d45702e828d3b598d407c79ff36a76da86656deae5400b8ba369d85"

  url "https://files.lunar.fyi/releases/Lunar-#{version}.dmg"
  name "Lunar"
  desc "Adaptive brightness for external displays"
  homepage "https://lunar.fyi/"

  livecheck do
    url "https://files.lunar.fyi/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Lunar.app"
  binary "#{appdir}/Lunar.app/Contents/Helpers/lunarCLI", target: "lunar"

  uninstall quit: "fyi.lunar.Lunar"

  zap trash: [
    "~/.config/lunar",
    "~/.local/bin/lunar",
    "~/Library/Application Support/Limba/fyi.lunar.Lunar",
    "~/Library/Application Support/Lunar",
    "~/Library/Caches/fyi.lunar.Lunar",
    "~/Library/Caches/lunarCLI",
    "~/Library/Caches/LunarProductIcon.png",
    "~/Library/Caches/SentryCrash/Lunar",
    "~/Library/HTTPStorages/fyi.lunar.Lunar",
    "~/Library/HTTPStorages/fyi.lunar.Lunar.binarycookies",
    "~/Library/HTTPStorages/lunarCLI",
    "~/Library/Logs/Lunar",
    "~/Library/Preferences/fyi.lunar.Lunar.plist",
    "~/Library/WebKit/fyi.lunar.Lunar",
  ]
end
