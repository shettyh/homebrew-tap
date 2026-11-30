cask "rem" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.0"
  sha256 arm:   "d1e66f30319476b2369d62274c27ffede06ca14b0dfeb6235d2a7aa5c448d4aa",
         intel: "31c29652542bfad03c3b0f01d36041536afc7de53fb0e421b9e7defb5b7bfd05"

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

  zap trash: [
    "~/Library/Application Support/com.shettyh.rem",
    "~/Library/Caches/com.shettyh.rem",
    "~/Library/Preferences/com.shettyh.rem.plist",
    "~/Library/Saved Application State/com.shettyh.rem.savedState",
  ]
end
