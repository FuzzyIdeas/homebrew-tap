cask "cling" do
  version "3.7.4"
  sha256 "aeaf7692c37d900983be7966f9058e8dc6c6311d42ecc197279a8202df088498"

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
