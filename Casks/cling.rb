cask "cling" do
  version "3.7.3"
  sha256 "1d17d2895242c079ca02fd0e0b3a9d08e12ac4ae7b31d895112f395a8f5e4a67"

  url "https://files.lowtechguys.com/releases/Cling-#{version}.dmg"
  name "Cling"
  desc "Fuzzy file finder"
  homepage "https://lowtechguys.com/cling/"

  livecheck do
    url "https://files.lowtechguys.com/cling/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Cling.app"
  binary "#{appdir}/Cling.app/Contents/Helpers/ClingCLI", target: "cling"

  uninstall launchctl: "com.lowtechguys.Cling.catch-up",
            quit:      "com.lowtechguys.Cling"

  zap trash: [
    "~/.local/bin/cling",
    "~/Library/Application Scripts/com.lowtechguys.Cling",
    "~/Library/Application Support/Cling",
    "~/Library/Application Support/Limba/com.lowtechguys.Cling",
    "~/Library/Caches/com.lowtechguys.Cling",
    "~/Library/Caches/SentryCrash/Cling",
    "~/Library/HTTPStorages/com.lowtechguys.Cling",
    "~/Library/HTTPStorages/com.lowtechguys.Cling.binarycookies",
    "~/Library/Logs/Cling",
    "~/Library/Preferences/com.lowtechguys.Cling.plist",
    "~/Library/WebKit/com.lowtechguys.Cling",
  ]
end
