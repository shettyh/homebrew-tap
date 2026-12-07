cask "rem" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.0"
  sha256 arm:   "57af738c20eee98d2d9009d2270e97d7dc2fc209553fc947917624d6a88daf24",
         intel: "730ab3756e0f63f0ecc765816d1f74c20f907bc0fa7ea31c0696922aab931907"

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
