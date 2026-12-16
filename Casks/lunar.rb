cask "lunar" do
  version "7.0.0b56"
  sha256 "56a54965ba4a579a438d6e3e42d11fa6b931d6e17ad013ae40b94e599a7f5863"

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
