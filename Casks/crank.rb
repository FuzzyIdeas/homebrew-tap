cask "crank" do
  version "2.4.5"
  sha256 "d3b81896102d1bc8e3bf3fb2be21ec62071f164fa44d65e5bf7f86e9c66034c3"

  url "https://files.lowtechguys.com/releases/Crank-#{version}.dmg"
  name "Crank"
  desc "Run scripts, apps and Shortcuts on system events"
  homepage "https://lowtechguys.com/crank/"

  livecheck do
    url "https://files.lowtechguys.com/crank/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Crank.app"
  binary "#{appdir}/Crank.app/Contents/Helpers/CrankCLI", target: "crank"

  uninstall quit: "com.lowtechguys.Crank"

  zap trash: [
    "~/.local/bin/crank",
    "~/Library/Application Support/Crank",
    "~/Library/Application Support/Limba/com.lowtechguys.Crank",
    "~/Library/Caches/com.lowtechguys.Crank",
    "~/Library/Caches/SentryCrash/Crank",
    "~/Library/HTTPStorages/com.lowtechguys.Crank",
    "~/Library/HTTPStorages/com.lowtechguys.Crank.binarycookies",
    "~/Library/Logs/Crank",
    "~/Library/Preferences/com.lowtechguys.Crank.plist",
    "~/Library/WebKit/com.lowtechguys.Crank",
  ]
end
