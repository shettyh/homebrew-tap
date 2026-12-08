cask "rem" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.1"
  sha256 arm:   "1b257f66a86587fc6686f71c4cfd65e90758fea357360161fb317c4eac080ca3",
         intel: "7e861580f5d36732d6dd0266dfb1ff57285bc726d917e5ea72b50bc1775d637b"

  url "https://github.com/shettyh/rem/releases/download/v#{version}/rem_#{version}_#{arch}.dmg",
      verified: "github.com/shettyh/rem/"
  name "rem"
  desc "Local-first spaced repetition across desktop, terminal, and iPhone"
  homepage "https://shettyh.github.io/rem/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "rem.app"
  binary "#{appdir}/rem.app/Contents/MacOS/rem"

  caveats <<~EOS
    To install bundled AI agent skills for detected local agents, run:
      rem skill install
  EOS

  zap trash: [
    "~/Library/Application Support/com.shettyh.rem",
    "~/Library/Caches/com.shettyh.rem",
    "~/Library/Preferences/com.shettyh.rem.plist",
    "~/Library/Saved Application State/com.shettyh.rem.savedState",
  ]
end
