cask "boltclip" do
  version "1.0.1"
  sha256 "e6ad58b0d75c08c03871b6b668b0ea5d1f63834de5c58a7c3567af4006edc80b"

  url "https://github.com/douwantech/boltclip/releases/download/v#{version}/BoltClip-#{version}.dmg"
  name "BoltClip"
  desc "Fast offline macOS menu bar clipboard history manager with image OCR"
  homepage "https://github.com/douwantech/boltclip"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "BoltClip.app"

  uninstall quit: "com.boltclip.app"

  zap trash: [
    "~/Library/Application Support/com.boltclip.app",
    "~/Library/Preferences/com.boltclip.app.plist",
  ]
end
