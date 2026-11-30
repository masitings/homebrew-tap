cask "githawk" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "949af6354bed568bd079ef0bcd699a5153fd5724805677a7648ba9def4fe271d",
         intel: "2a0b415c663be22241d59cea37640bf2bdcad93f8ce7f4a6104985516fca6638"

  url "https://github.com/masitings/githawk/releases/download/v#{version}/GitHawk_#{version}_#{arch}.dmg"
  name "GitHawk"
  desc "Fast, local-first Git client"
  homepage "https://github.com/masitings/githawk"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "GitHawk.app"

  zap trash: [
    "~/Library/Application Support/app.githawk.desktop",
    "~/Library/Caches/app.githawk.desktop",
    "~/Library/Preferences/app.githawk.desktop.plist",
    "~/Library/Saved Application State/app.githawk.desktop.savedState",
    "~/Library/WebKit/app.githawk.desktop",
  ]
end
