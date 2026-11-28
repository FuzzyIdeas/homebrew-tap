cask "studioicc" do
  version "1.4"
  sha256 "5a976823411192ce35293f6e48177b7c840b27f14e97c905b44d1623b88b19ad"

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
