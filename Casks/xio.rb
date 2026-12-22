cask "xio" do
  version "1.0.0"
  sha256 "23551b6bbf97d9e28717d638f37277913a0a4786a4ad8e7a00e0b5c892fc7861"

  url "https://github.com/xsology-com/XioReleases/releases/download/v#{version}/Xio.dmg"
  name "Xio"
  desc "Fast, minimalistic, keyboard-driven image viewer"
  homepage "https://xsology.com/xio"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Xio.app"

  zap trash: [
    "~/Library/Application Support/Xio",
    "~/Library/Caches/com.xsology.Xio",
    "~/Library/Preferences/com.xsology.Xio.plist",
    "~/Library/Saved Application State/com.xsology.Xio.savedState",
  ]
end
