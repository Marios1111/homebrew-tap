# LidPilot Homebrew tap

[LidPilot](https://lidpilot.app/) is a free, open-source menu bar app for Apple silicon MacBooks running macOS 15 or later. [Source code](https://github.com/Marios1111/lidpilot)

## Install

Review [the cask](Casks/lidpilot.rb) and use its full name. Homebrew grants [trust to this cask](https://docs.brew.sh/Tap-Trust) when you install it.

```sh
brew install --cask Marios1111/tap/lidpilot
```

## Update LidPilot

Finish your work and keep the lid open. Turn off Agent Tasks and all sessions, wait for **Off** and resolve any [recovery warning](https://github.com/Marios1111/lidpilot/blob/main/docs/RECOVERY.md).

### In the app

Open **Settings → Updates**, choose **Sparkle** and click **Check for Updates…**. Sparkle is the default from 2.0.6, including on Homebrew installs. LidPilot respects an explicit choice of Homebrew or Manual. You decide when to install.

Sparkle handles the helper and leaves Launch at login alone. It updates the app without changing your Homebrew receipt. Use only one updater per release.

### With Homebrew

- **Starting from 2.0.6 or later**, select **Settings → Updates → Homebrew → Copy Command & Quit**. Keep Launch at login, your hooks and the CLI link in place. LidPilot copies the command when it’s safe to quit. You run it yourself.
- **Starting from 2.0.5 or earlier**, follow the [older replacement steps](https://github.com/Marios1111/lidpilot/blob/main/docs/HOMEBREW.md#required-cleanup-before-homebrew-removal-or-replacement) first. Disable Launch at login, remove the helper if installed, wait for confirmation and quit. Keep your hooks and CLI link.

Once LidPilot quits, run this in Terminal.

```sh
brew update && brew upgrade --cask --greedy Marios1111/tap/lidpilot
```

Reopen LidPilot even if there was no upgrade. After **Copy Command & Quit**, LidPilot tries to restore a previously enabled helper. macOS may ask for approval. Restore any settings you turned off by hand. Check **Helper & Recovery** before using closed-lid modes.

The cask declares `auto_updates true` because LidPilot can update itself. [Homebrew’s `--greedy` flag](https://docs.brew.sh/Manpage) includes it in the upgrade.

## Remove LidPilot

Complete the [uninstall guide](https://github.com/Marios1111/lidpilot/blob/main/docs/UNINSTALL.md) before uninstalling. Homebrew cannot release a wake session or unregister the helper. Remove hooks and the CLI link while the app is installed, disable Launch at login, remove the helper and quit before you run `brew uninstall --cask lidpilot`.
