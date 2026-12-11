cask "onedesk" do
  version "0.14.4"

  # Dual-arch releases: Apple Silicon gets the arm64 dmg, Intel the plain one.
  # Both come from the same GitHub release; sha256 lines are rewritten by CI
  # (release.yml "Update the Homebrew tap" step) on every version bump.
  if Hardware::CPU.arm?
    sha256 "897b3e791336f6ebdd1f2fc04bb48686e80a2a3edd3cd72609adc1b912785be7"
    url "https://github.com/futuremeng/OneDesk/releases/download/v#{version}/OneDesk-#{version}-arm64.dmg"
  else
    sha256 "ba60ddd0bfc199bac23fd44bafa7b3fd8d3eaa1f8512a49130122d22e198b63b"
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