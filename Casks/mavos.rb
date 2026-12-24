# Homebrew cask（scripts/release.sh 填好版本和校验和，生成在 build/release/<版本>/mavos.rb）。
# scripts/publish-release.sh 把它提交到 tap 仓库（Config/Release.env 的 MAVOS_TAP_REPO，GitHub 上叫 homebrew-tap）的
# Casks/ 下，用户就能 brew install --cask <组织>/tap/mavos
cask "mavos" do
  version "0.1.0-beta.26"
  sha256 "1dfcd5eb9ab915e347ea7654c4a1101db1c7e9f33ab5a18f526005262ccca962"

  url "https://dl.mavos.ai/v#{version}/Mavos-#{version}.dmg"
  name "Mavos"
  desc "Run coding agents side by side in native terminals"
  homepage "https://mavos.ai/"

  # App 自己用 Sparkle 更新，brew upgrade 不用管它
  auto_updates true
  # 现在只有 Apple 芯片版（见 docs/release.md）
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Mavos.app"

  # 终端在后台进程 mavosd 里跑（登记成 Mavos 的后台项），卸载时停掉它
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
