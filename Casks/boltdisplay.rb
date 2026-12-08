cask "boltdisplay" do
  version "1.1.2,20261208091204"
  sha256 "48287ad5caf617365405b7a77b740a31ca253f2a28a06b2383748b00a7dd02c5"

  url "https://boltdisplay.com/download/BoltDisplay-#{version.csv.first}-#{version.csv.second}.dmg"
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

  depends_on macos: :big_sur

  app "BoltDisplay.app"
  app "BoltDisplay Receiver.app"

  uninstall quit: [
    "com.boltdisplay.sender",
    "com.boltdisplay.receiver",
  ]

  zap trash: [
    "~/Library/Application Support/BoltDisplay",
    "~/Library/Application Support/BoltDisplay Receiver",
    "~/Library/Preferences/com.boltdisplay.receiver.plist",
    "~/Library/Preferences/com.boltdisplay.sender.plist",
  ]

  caveats <<~EOS
    BoltDisplay.app (Sender) requires macOS 14.0 (Sonoma) or later.
    BoltDisplay Receiver.app supports macOS 11.0 (Big Sur) or later.
    If you installed the optional virtual audio driver (/Library/Audio/Plug-Ins/HAL/BoltDisplayAudio.driver),
    remove it from within BoltDisplay before uninstalling.
  EOS
end
