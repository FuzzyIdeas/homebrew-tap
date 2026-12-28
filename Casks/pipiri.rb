cask "pipiri" do
  version "2.3.9"
  sha256 "cb5c1c1a07b5f0cbf94b06e3533b835139399db331829f0f1669768cb7af75a1"

  url "https://files.lowtechguys.com/releases/Pipiri-#{version}.dmg"
  name "Pipiri"
  desc "Picture-in-picture for any window"
  homepage "https://lowtechguys.com/pipiri/"

  livecheck do
    url "https://files.lowtechguys.com/pipiri/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Pipiri.app"

  uninstall quit: "com.lowtechguys.Pipiri"

  zap trash: [
    "~/Library/Application Support/com.lowtechguys.Pipiri",
    "~/Library/Application Support/Limba/com.lowtechguys.Pipiri",
    "~/Library/Caches/com.lowtechguys.Pipiri",
    "~/Library/Caches/SentryCrash/Pipiri",
    "~/Library/HTTPStorages/com.lowtechguys.Pipiri",
    "~/Library/HTTPStorages/com.lowtechguys.Pipiri.binarycookies",
    "~/Library/Logs/Pipiri",
    "~/Library/Preferences/com.lowtechguys.Pipiri.plist",
    "~/Library/WebKit/com.lowtechguys.Pipiri",
  ]
end
