cask "meander" do
  version "1.0.0"
  sha256 "5ea4cee186e765a6fadd658a9da19e5b63273f7fe11de8b0f32e9995e760640d"

  url "https://files.lowtechguys.com/releases/Meander-#{version}.dmg"
  name "Meander"
  desc "Trackpad drum pad and instrument"
  homepage "https://lowtechguys.com/meander/"

  livecheck do
    url "https://files.lowtechguys.com/meander/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Meander.app"

  uninstall quit: "com.lowtechguys.Meander"

  zap trash: [
    "~/Library/Caches/com.lowtechguys.Meander",
    "~/Library/Caches/Meander",
    "~/Library/HTTPStorages/com.lowtechguys.Meander",
    "~/Library/HTTPStorages/com.lowtechguys.Meander.binarycookies",
    "~/Library/Preferences/com.lowtechguys.Meander.plist",
    "~/Library/WebKit/com.lowtechguys.Meander",
  ]
end
