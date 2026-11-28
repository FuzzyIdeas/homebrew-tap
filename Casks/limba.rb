cask "limba" do
  version "0.2.0"
  sha256 "05bb73e16d36d7e4a5c08aca167b56b7c11a64872ccbdc2dff06bcc1a781de69"

  url "https://files.lowtechguys.com/releases/Limba-#{version}.dmg"
  name "Limba"
  desc "Translate apps into your language with AI"
  homepage "https://lowtechguys.com/limba/"

  livecheck do
    url "https://files.lowtechguys.com/limba/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Limba.app"
  binary "#{appdir}/Limba.app/Contents/Helpers/limba", target: "limba"

  uninstall quit: "com.lowtechguys.Limba"

  zap trash: [
    "~/.local/bin/limba",
    "~/Library/Application Support/com.lowtechguys.Limba",
    "~/Library/Application Support/Limba",
    "~/Library/Caches/com.lowtechguys.Limba",
    "~/Library/Caches/Limba",
    "~/Library/HTTPStorages/com.lowtechguys.Limba",
    "~/Library/HTTPStorages/com.lowtechguys.Limba.binarycookies",
    "~/Library/Preferences/com.lowtechguys.Limba.plist",
    "~/Library/Preferences/limba.plist",
    "~/Library/WebKit/com.lowtechguys.Limba",
  ]
end
