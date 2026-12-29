cask "lidpilot" do
  version "2.0.6"
  sha256 "1dac15d5a6a79539f7cec0db6be9009620ec1aa2cea4c076e751cf8654a87670"

  url "https://github.com/Marios1111/lidpilot/releases/download/v#{version}/LidPilot-#{version}.dmg"
  name "LidPilot"
  desc "Control bounded keep-awake sessions from the menu bar"
  homepage "https://lidpilot.app/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "LidPilot.app"

  caveats <<~EOS
    Keep the lid open. Turn off Agent Tasks and sessions. Wait for Off.
    Sparkle is the default, including for Homebrew installs. To upgrade
    with Homebrew from 2.0.6 or later, use Settings → Updates → Homebrew →
    Copy Command & Quit. Run the command in Terminal, then reopen LidPilot.
    For older versions, reinstall or removal, follow the cleanup guide
    before replacing the app. Remove hooks and the CLI link only to uninstall.
    https://github.com/Marios1111/lidpilot/blob/main/docs/HOMEBREW.md
  EOS
end
