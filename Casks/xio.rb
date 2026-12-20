cask "xio" do
  version "1.0.0"
  sha256 "b6748433d86a8437c8d544cfc1e9d218a635e80fe9530aefc08185c41f21b8bf"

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
