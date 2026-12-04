cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.1"
  sha256 arm:   "72e37158da2c549647bc34763111377f122f9428646d9b848479616865040572",
         intel: "b7008f25ee2ba42eaa4e6ef3f79713ae8b0cba05b27ff202badeccc3b7cb0f19"

  url "https://github.com/7788dev/PandaTv/releases/download/v#{version}/Panda-#{version}-mac-#{arch}.dmg"
  name "PandaTv"
  desc "Open-source cross-platform video streaming client with real-time danmaku"
  homepage "https://github.com/7788dev/PandaTv"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Panda.app"

  zap trash: [
    "~/Library/Application Support/Panda",
    "~/Library/Preferences/com.panda.desktop.plist",
    "~/Library/Saved Application State/com.panda.desktop.savedState",
  ]
end
