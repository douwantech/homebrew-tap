class Ship < Formula
  desc "Opinionated iOS and macOS release and notarization CLI built on asc"
  homepage "https://github.com/douwantech/ship"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/douwantech/ship/releases/download/v#{version}/ship_#{version}_darwin_arm64.tar.gz"
      sha256 "5a01d0cbb26d4e0f8e0a4cf87bffe664458ee5e306f153ddd9ff6d1f53ef1228"
    end
    on_intel do
      url "https://github.com/douwantech/ship/releases/download/v#{version}/ship_#{version}_darwin_amd64.tar.gz"
      sha256 "0a02ab085fc4dc59627420a2f888a936df04df55734e2875cd8d96634f037c32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/douwantech/ship/releases/download/v#{version}/ship_#{version}_linux_arm64.tar.gz"
      sha256 "84fd5395fa2ac816c3547e90c2f31e1c44894f4f365cbd87b33b72e53e7745eb"
    end
    on_intel do
      url "https://github.com/douwantech/ship/releases/download/v#{version}/ship_#{version}_linux_amd64.tar.gz"
      sha256 "b865bd19cfa0255b1f07c8d7a36799f852745fd3f1f813e4d8909e86c2c1e86e"
    end
  end

  def install
    bin.install "ship"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ship version")
  end
end
