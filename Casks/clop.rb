cask "clop" do
  version "3.8.10"
  sha256 "1a31dc97af67e79110af7e1cc55b02d95f30830b0e14fbdd15ad39f1ffca6f08"

  url "https://files.lowtechguys.com/releases/Clop-#{version}.dmg"
  name "Clop"
  desc "Image, video and clipboard optimiser"
  homepage "https://lowtechguys.com/clop/"

  livecheck do
    url "https://files.lowtechguys.com/clop/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Clop.app"
  binary "#{appdir}/Clop.app/Contents/Helpers/ClopCLI", target: "clop"

  uninstall quit: "com.lowtechguys.Clop"

  zap trash: [
    "~/.clop-debug-logs",
    "~/.local/bin/clop",
    "~/Library/Application Scripts/com.lowtechguys.Clop",
    "~/Library/Application Scripts/com.lowtechguys.Clop.CLI",
    "~/Library/Application Support/Clop",
    "~/Library/Application Support/Limba/com.lowtechguys.Clop",
    "~/Library/Caches/Clop",
    "~/Library/Caches/com.lowtechguys.Clop",
    "~/Library/Caches/SentryCrash/Clop",
    "~/Library/Daemon Containers/*/Data/com.apple.kvs/ChangeTokens/NoEncryption/Clop/*.com.lowtechguys.Clop",
    "~/Library/HTTPStorages/com.lowtechguys.Clop",
    "~/Library/HTTPStorages/com.lowtechguys.Clop.binarycookies",
    "~/Library/Logs/Clop",
    "~/Library/Preferences/com.lowtechguys.Clop.CLI.plist",
    "~/Library/Preferences/com.lowtechguys.Clop.plist",
    "~/Library/WebKit/com.lowtechguys.Clop",
  ]
end
