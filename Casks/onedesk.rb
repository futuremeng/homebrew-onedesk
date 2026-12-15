cask "onedesk" do
  version "0.14.628"

  # Dual-arch releases: Apple Silicon gets the arm64 dmg, Intel the plain one.
  # Both come from the same GitHub release; sha256 lines are rewritten by CI
  # (release.yml "Update the Homebrew tap" step) on every version bump.
  if Hardware::CPU.arm?
    sha256 "edcaae90d5ee55ff1ea178b6768f96a13380a56de46d1eac7a6329efbbe7fde8"
    url "https://github.com/futuremeng/OneDesk/releases/download/v#{version}/OneDesk-#{version}-arm64.dmg"
  else
    sha256 "4139d240ad5018db8b1c6682093b7ec8a925a590350c1e38bf9cf06848d3117e"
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