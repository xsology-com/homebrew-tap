cask "xio" do
  version "1.0.0"
  sha256 "6168c3ddeb107404449afb8b11eb1557fff9c0ab7cac59a5dcd08d4853407d9d"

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
