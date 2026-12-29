# Homebrew cask (scripts/release.sh fills in the version and checksum and writes it to
# build/release/<version>/mavos.rb).
# scripts/publish-release.sh commits it to Casks/ in the tap repo (MAVOS_TAP_REPO in Config/Release.env, called
# homebrew-tap on GitHub), after which users can run brew install --cask <org>/tap/mavos
cask "mavos" do
  version "0.1.0-beta.31"
  sha256 "0a270e3dddfe26db74bb080b6547a0bc1288996ff3773564d74d3c24e25e782f"

  url "https://dl.mavos.ai/v#{version}/Mavos-#{version}.dmg"
  name "Mavos"
  desc "Run coding agents side by side in native terminals"
  homepage "https://mavos.ai/"

  # The app updates itself with Sparkle, brew upgrade doesn't have to handle it
  auto_updates true
  # Only for Apple silicon at the moment (see docs/release.md)
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Mavos.app"

  # Terminals run in the daemon mavosd (registered as a background item of Mavos); stop it on uninstall
  uninstall launchctl: "ai.mavos.mac.daemon",
            quit:      "ai.mavos.mac"

  zap trash: [
    "~/Library/Application Support/ai.mavos.mac",
    "~/Library/Caches/ai.mavos.mac",
    "~/Library/HTTPStorages/ai.mavos.mac",
    "~/Library/Preferences/ai.mavos.mac.plist",
    "~/Library/Saved Application State/ai.mavos.mac.savedState",
  ]
end
