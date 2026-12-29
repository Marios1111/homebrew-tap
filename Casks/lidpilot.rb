cask "lidpilot" do
  version "2.0.5"
  sha256 "9ad97661b8c5fabc4d63d18dc1c4a3760af2fed9050a18a6d9b874290edfa281"

  url "https://github.com/Marios1111/lidpilot/releases/download/v#{version}/LidPilot-#{version}.dmg"
  name "LidPilot"
  desc "Control bounded keep-awake sessions from the menu bar"
  homepage "https://lidpilot.app/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "LidPilot.app"

  caveats <<~EOS
    Keep the lid open. Turn off Agent Tasks and all sessions. Wait for Off
    and resolve any recovery warning. For uninstall only, remove LidPilot
    hooks and the CLI link while the app is installed. Keep them for upgrades.
    Disable Launch at login. In Settings → Helper & Recovery, remove the helper
    if installed and wait for confirmation. Quit LidPilot before replacement
    or removal. Homebrew cannot perform this cleanup for you.
  EOS
end
