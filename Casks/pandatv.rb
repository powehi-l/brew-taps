cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.2"
  sha256 arm:   "23786e26d1835566461b89e07718ff8c1d677319b88531c46e8b068bb1afb23c",
         intel: "9ff52efc95a76470c2a1cf8ca28d48f9878ad335c6794e589b5adc440613decb"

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
