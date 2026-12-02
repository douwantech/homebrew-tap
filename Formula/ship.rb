class Ship < Formula
  desc "Opinionated iOS and macOS release and notarization CLI built on asc"
  homepage "https://github.com/douwantech/ship"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/douwantech/ship/releases/download/v#{version}/ship_#{version}_darwin_arm64.tar.gz"
      sha256 "832794a387f79fe262e3cbd0c268665c0cd8c00063c5a638482a4d051083c9bd"
    end
    on_intel do
      url "https://github.com/douwantech/ship/releases/download/v#{version}/ship_#{version}_darwin_amd64.tar.gz"
      sha256 "d4919c35192e9205b5e1f998bb3030d1498567c43a8f89505955a99eac19b9aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/douwantech/ship/releases/download/v#{version}/ship_#{version}_linux_arm64.tar.gz"
      sha256 "4715d697e85869ec0f5873282fb3710aa9494a7a43ac79f22768e704109dc150"
    end
    on_intel do
      url "https://github.com/douwantech/ship/releases/download/v#{version}/ship_#{version}_linux_amd64.tar.gz"
      sha256 "3676214025c6e78a08872381d62b201763901ce6a48f28e8aba4ef2394fd2011"
    end
  end

  def install
    bin.install "ship"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ship version")
  end
end
