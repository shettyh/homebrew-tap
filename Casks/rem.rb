cask "rem" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.2"
  sha256 arm:   "af2b820a9e09eeebb9d28ec2fadcda3c9d0c4aa09c2a36943c3fec7735626d2b",
         intel: "32150ccf19fa6f673620258e33a5854d32a4c7b3e306a985a1d10d1b23b9b4a7"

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
