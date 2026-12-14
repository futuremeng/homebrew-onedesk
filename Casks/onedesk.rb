cask "onedesk" do
  version "0.14.627"

  # Dual-arch releases: Apple Silicon gets the arm64 dmg, Intel the plain one.
  # Both come from the same GitHub release; sha256 lines are rewritten by CI
  # (release.yml "Update the Homebrew tap" step) on every version bump.
  if Hardware::CPU.arm?
    sha256 "e9dda853d1410f07854b1f468ae7ad0077a67922227387a44db9220cf5778c16"
    url "https://github.com/futuremeng/OneDesk/releases/download/v#{version}/OneDesk-#{version}-arm64.dmg"
  else
    sha256 "5c7a85935a830635465c7a8c22260eb5ae7716751f2be814fd811b15eada8edc"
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