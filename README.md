# LidPilot Homebrew tap

[LidPilot](https://lidpilot.app/) is a free, open-source menu bar app for Apple silicon MacBooks running macOS 15 or later. [Source code](https://github.com/Marios1111/lidpilot)

## Install

Review [the cask](Casks/lidpilot.rb) and use its full name. Homebrew grants [trust to this cask](https://docs.brew.sh/Tap-Trust) when you install it.

```sh
brew install --cask Marios1111/tap/lidpilot
```

## Upgrade or remove

Homebrew cannot release a wake session or unregister LidPilot’s helper. Finish your work first and keep the lid open.

1. Turn off Agent Tasks and all sessions. Wait for **Off**. Resolve any [recovery warning](https://github.com/Marios1111/lidpilot/blob/main/docs/RECOVERY.md) before continuing.
2. Keep the hooks and CLI link for an upgrade. For a full uninstall, remove them while LidPilot is still installed.
3. In **Settings → General**, turn off **Launch at login**. In **Settings → Helper & Recovery**, remove the helper if installed and wait for confirmation.
4. Quit LidPilot normally. Follow the [cleanup guide](https://github.com/Marios1111/lidpilot/blob/main/docs/HOMEBREW.md) before replacing, reinstalling or removing the app.

Once cleanup is complete, run the upgrade.

```sh
brew update && brew upgrade --cask --greedy Marios1111/tap/lidpilot
```

Open LidPilot, enable the helper again for closed-lid modes and restore Launch at login if you use it.

LidPilot defaults to Homebrew for updates when it detects a Homebrew installation. You can change that choice in **Settings → Updates**. The cask has `auto_updates true` because Sparkle is available as an option. [Homebrew’s `--greedy` flag](https://docs.brew.sh/Manpage) includes the cask in the upgrade.
