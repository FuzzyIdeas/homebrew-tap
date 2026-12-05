cask "cling" do
  version "3.7.1"
  sha256 "aa1608e6f25c8f47b3344d4f689b293588c74852ed44dd37f2d4470de9142b5b"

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
