cask "boltdisplay" do
  version "1.2.2,20261221150226"
  sha256 "3fbb7e95ed4bfde9c50329c54ceacb68b7a102cdba6a7f340774af655c613f6b"

  url "https://boltdisplay.com/download/BoltDisplay-1.2.2-20261221150226.dmg"
  name "BoltDisplay"
  desc "Use an old 5K iMac or Mac as a 5K 60Hz external monitor over Thunderbolt"
  homepage "https://boltdisplay.com/"

  livecheck do
    url "https://boltdisplay.com/version.json"
    strategy :json do |json|
      next if json["version"].blank? || json["build"].blank?

      "#{json["version"]},#{json["build"]}"
    end
  end

  conflicts_with cask: "boltdisplay@2"
  depends_on macos: :big_sur

  app "BoltDisplay.app"

  uninstall quit: [
    "com.boltdisplay.app",
    "com.boltdisplay.sender",
    "com.boltdisplay.receiver",
  ]

  zap trash: [
    "~/Library/Application Support/BoltDisplay",
    "~/Library/Application Support/BoltDisplay Receiver",
    "~/Library/Preferences/com.boltdisplay.app.plist",
    "~/Library/Preferences/com.boltdisplay.receiver.plist",
    "~/Library/Preferences/com.boltdisplay.sender.plist",
  ]

  caveats <<~EOS
    Sharing this Mac's screen requires macOS 13.0 (Ventura) or later. Making it a display requires macOS 11.0 (Big Sur) or later.
    If you installed the optional virtual audio driver (/Library/Audio/Plug-Ins/HAL/BoltDisplayAudio.driver),
    remove it from within BoltDisplay before uninstalling.
  EOS
end
