cask "linnet" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "bc97e6c7e8eb5f50f5c9d0fb4eaaf0644020763811fedd072ff921cf5f4e578f",
         intel: "95c27e5142a62cdc4471fd5eaab3b08da7b2134d4dea85288f1a88f32841deeb"

  url "https://github.com/oweneldridge/linnet/releases/download/v#{version}/Linnet_#{version}_#{arch}.dmg"
  name "Linnet"
  desc "Local-first Markdown knowledge base compatible with Obsidian vaults"
  homepage "https://linnet.md/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Linnet.app"

  zap trash: [
    "~/Library/Application Support/md.linnet.app",
    "~/Library/Caches/md.linnet.app",
    "~/Library/Preferences/md.linnet.app.plist",
    "~/Library/Saved Application State/md.linnet.app.savedState",
    "~/Library/WebKit/md.linnet.app",
  ]

  caveats <<~EOS
    Linnet is currently an unsigned alpha build.
    On first launch, right-click Linnet.app and choose Open, or run:
      xattr -dr com.apple.quarantine /Applications/Linnet.app
  EOS
end
