cask "githawk" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "71bc403beb216a175b63b95e9ef1835bab9e34e0e95c4d1045e971bdf870a3d8",
         intel: "27d106f99712189cf3ced66f5b4c1e514f1045eed2f262a99c79e34e279c5986"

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
