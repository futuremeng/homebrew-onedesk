cask "onedesk" do
  version "0.14.626"

  # Dual-arch releases: Apple Silicon gets the arm64 dmg, Intel the plain one.
  # Both come from the same GitHub release; sha256 lines are rewritten by CI
  # (release.yml "Update the Homebrew tap" step) on every version bump.
  if Hardware::CPU.arm?
    sha256 "97333c5fbb9df993c4e3eccaf69c652c4bd3197b27bac2fcb69d066841f1dd44"
    url "https://github.com/futuremeng/OneDesk/releases/download/v#{version}/OneDesk-#{version}-arm64.dmg"
  else
    sha256 "8df6c38d9d0f68ff7d353ecccccb6384c55245ae24a0023f8a647f154daa1d26"
    url "https://github.com/futuremeng/OneDesk/releases/download/v#{version}/OneDesk-#{version}.dmg"
  end

  name "OneDesk"
  desc "Word, Sheets, Slides, PDF and Markdown suite"
  homepage "https://github.com/futuremeng/OneDesk"

  # Not notarized yet (no Developer ID). Homebrew downloads via curl, which
  # leaves no quarantine flag, so Gatekeeper stays out of the way entirely.
  # Once CI notarizes, nothing here needs to change.
  app "OneDesk.app"

  zap trash: [
    "~/Library/Application Support/OneDesk",
    "~/Library/Caches/com.onedesk.app",
    "~/Library/Preferences/com.onedesk.app.plist",
    "~/Library/Saved Application State/com.onedesk.app.savedState",
  ]
end