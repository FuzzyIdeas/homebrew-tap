cask "keylume" do
  version "2.4.4"
  sha256 "aa1093822cbf22f2649a4b3a2ae1fb327471e75c1a54a18c342c91ddc305665e"

  url "https://files.lowtechguys.com/releases/Keylume-#{version}.dmg"
  name "Keylume"
  desc "On-screen keyboard that lights up pressed keys"
  homepage "https://lowtechguys.com/keylume/"

  livecheck do
    url "https://files.lowtechguys.com/keylume/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Keylume.app"
  binary "#{appdir}/Keylume.app/Contents/Helpers/KeylumeCLI", target: "keylume"

  uninstall quit: "com.lowtechguys.Keylume"

  zap trash: [
    "~/.local/bin/keylume",
    "~/Library/Application Support/Limba/com.lowtechguys.Keylume",
    "~/Library/Caches/com.lowtechguys.Keylume",
    "~/Library/Caches/SentryCrash/Keylume",
    "~/Library/HTTPStorages/com.lowtechguys.Keylume",
    "~/Library/HTTPStorages/com.lowtechguys.Keylume.binarycookies",
    "~/Library/Logs/Keylume",
    "~/Library/Preferences/com.lowtechguys.Keylume.plist",
    "~/Library/WebKit/com.lowtechguys.Keylume",
  ]
end
