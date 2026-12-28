cask "keylume" do
  version "2.5.1"
  sha256 "b4f8d34bd5213ae8f354b4aa08dfe1c01e440b1c69898ebd10f7b50d4cb72b09"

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
