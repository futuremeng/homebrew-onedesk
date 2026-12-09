cask "onedesk" do
  version "0.14.3"

  # Dual-arch releases: Apple Silicon gets the arm64 dmg, Intel the plain one.
  # Both come from the same GitHub release; sha256 lines are rewritten by CI
  # (release.yml "Update the Homebrew tap" step) on every version bump.
  if Hardware::CPU.arm?
    sha256 "f119f66e17a9acae2cd1f15be4dfa3fc7bd3fce50fee937da7a68cdcdaf999d8"
    url "https://github.com/futuremeng/OneDesk/releases/download/v#{version}/OneDesk-#{version}-arm64.dmg"
  else
    sha256 "f7ade45f5cbb26555d53af79106bd8ed93d177ab0a0b474800b2ad3f7b87fbef"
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