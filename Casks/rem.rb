cask "rem" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.5"
  sha256 arm:   "d0c10147f56e3d2e77eb8079ea2f3d35e392fc5fbeef5cda6e6ffa326a7ba4fc",
         intel: "16241c23390eda2ffe698cf9f3eef6206f8b5a7e213c0cb67875becd97d78276"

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
