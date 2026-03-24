cask "claude-status" do
  version "1.0.0"
  sha256 "58830085ddfb574fa760497b290f1ae588d17c2fe3ff78fda76f94ba81a28eef"

  url "https://github.com/sklinov/claude-status/releases/download/v#{version}/ClaudeStatus-#{version}.zip"
  name "Claude Status"
  desc "macOS menu bar app that monitors Claude service status"
  homepage "https://github.com/sklinov/claude-status"

  depends_on macos: ">= :monterey"

  app "Claude Status.app"

  caveats <<~EOS
    This app is not notarized. macOS may block it on first launch.
    To allow it, run:
      xattr -cr "/Applications/Claude Status.app"
  EOS

  zap trash: [
    "~/Library/Preferences/com.sklinov.claude-status.plist",
  ]
end
