cask "keylume" do
  version "2.5.0"
  sha256 "8559614f700cc26dd746e87fad0b6cc8bf6c74a7b59d898bd0a58f8ec8fa4505"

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
