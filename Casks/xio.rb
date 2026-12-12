cask "xio" do
  version "0.8.0"
  sha256 "b869c868ef62016c452f88c43cc60d4d14c0842e9179f533502ffb6138a56c92"

  url "https://github.com/xsology-com/XioReleases/releases/download/v#{version}/Xio.dmg"
  name "Xio"
  desc "Fast, minimalistic, keyboard-driven image viewer"
  homepage "https://xsology.com/xio"

  auto_updates true
  depends_on macos: :sonoma

  app "Xio.app"

  zap trash: [
    "~/Library/Application Support/Xio",
    "~/Library/Caches/com.xsology.Xio",
    "~/Library/Preferences/com.xsology.Xio.plist",
    "~/Library/Saved Application State/com.xsology.Xio.savedState",
  ]
end
