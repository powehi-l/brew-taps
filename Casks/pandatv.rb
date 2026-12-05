cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.4"
  sha256 arm:   "f321efe9a6013e46adc61c862055657b66f9db66cc0f7785593d817344d68135",
         intel: "ac5e3681dcd3bce239a2af428c4dc86f1259f4aa043d8e869e4ad4d9db36c213"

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
