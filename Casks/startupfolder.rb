cask "startupfolder" do
  version "1.2.2"
  sha256 "a4208575792c679b6c8ded2cddda5a2208e9bea6e4653dba78fa89ff8231d1d3"

  url "https://files.lowtechguys.com/releases/StartupFolder-#{version}.dmg"
  name "Startup Folder"
  desc "Run anything placed in a folder at login"
  homepage "https://lowtechguys.com/startupfolder/"

  livecheck do
    url "https://files.lowtechguys.com/startupfolder/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "StartupFolder.app"

  uninstall launchctl: "com.lowtechguys.StartupFolder",
            quit:      "com.lowtechguys.StartupFolder"

  zap trash: [
        "~/Library/Caches/com.lowtechguys.StartupFolder",
        "~/Library/Caches/startup-folder-favicons",
        "~/Library/HTTPStorages/com.lowtechguys.StartupFolder",
        "~/Library/HTTPStorages/com.lowtechguys.StartupFolder.binarycookies",
        "~/Library/Preferences/com.lowtechguys.StartupFolder.plist",
        "~/Library/Saved Application State/com.lowtechguys.StartupFolder.savedState",
        "~/Library/WebKit/com.lowtechguys.StartupFolder",
      ],
      rmdir: "~/Startup"
end
