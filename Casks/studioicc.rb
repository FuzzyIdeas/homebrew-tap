cask "studioicc" do
  version "1.5"
  sha256 "0556d57c0642f6ddcdb6c3c75f54dd956eeafb534575bee275de38d7362b976d"

  url "https://files.lowtechguys.com/releases/StudioICC-#{version}.dmg"
  name "StudioICC"
  desc "Apply and persist ICC profiles on Apple displays"
  homepage "https://lowtechguys.com/studioicc/"

  livecheck do
    url "https://files.lowtechguys.com/studioicc/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "StudioICC.app"

  uninstall quit: "com.lowtechguys.StudioICC"

  zap trash: [
    "~/Library/Application Support/StudioICC",
    "~/Library/Caches/com.lowtechguys.StudioICC",
    "~/Library/HTTPStorages/com.lowtechguys.StudioICC",
    "~/Library/HTTPStorages/com.lowtechguys.StudioICC.binarycookies",
    "~/Library/Logs/StudioICC",
    "~/Library/Preferences/com.lowtechguys.StudioICC.plist",
    "~/Library/WebKit/com.lowtechguys.StudioICC",
  ]
end
