cask "rem" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.4"
  sha256 arm:   "d87ec1036e4e6ab98d998ea273ea7402eb1642562d9355af03bfcc58e84a86d1",
         intel: "3df4978649916fcb53e0bd33ec834b064811fc9f96cf686369c3788142025f0a"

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
