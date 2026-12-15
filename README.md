# DotaSense Scoop Bucket

[![Tests](https://github.com/Shjabbour/scoop-dotasense/actions/workflows/ci.yml/badge.svg)](https://github.com/Shjabbour/scoop-dotasense/actions/workflows/ci.yml)

Official vendor-maintained [Scoop](https://scoop.sh) bucket for
[DotaSense](https://dotasense.com/), a free Dota 2 timer app for Windows.
DotaSense provides audio and visual reminders for camp stacks, runes, Roshan,
Tormentor, siege creeps, and custom events. The Windows app also includes an
optional always-on-top overlay and local Valve Game State Integration clock
synchronization.

## Get DotaSense for Windows

Use **one** installation method. For a regular Windows install, go to the
[Windows installer and file checker](https://dotasense.com/download/verify).
If you already use Scoop, follow the steps below to keep Scoop managing the app.

### Check the version

Add the DotaSense bucket once, then refresh the local manifests.

```powershell
scoop bucket add dotasense https://github.com/Shjabbour/scoop-dotasense
scoop update
scoop info dotasense/dotasense
```

Compare the available version with the one on the
[Windows installer page](https://dotasense.com/download/verify). If they
differ, wait for the bucket to catch up or report the mismatch. New users
can choose the signed Windows installer instead.

### Install with Scoop

```powershell
scoop install dotasense/dotasense
```

Scoop verifies the SHA-256 of the versioned
[GitHub release](https://github.com/Shjabbour/dota-releases/releases).
It extracts the installer and the app inside it, then creates a DotaSense
shortcut. The installer itself does not run.

### Update an existing Scoop installation

Refresh the manifests and compare versions as above. When the available
version matches the Windows installer page, run this command.

```powershell
scoop update dotasense
```

## What to expect

- Windows 10 or Windows 11, 64-bit only.
- The timer core is free. Optional Pro features are separate.
- To verify the app, right-click `DotaSense.exe`, choose **Properties**, then
  **Digital Signatures** and **Details**. Confirm the signature is valid and
  the publisher matches the [Windows installer page](https://dotasense.com/download/verify).
  Stop if either check fails.
- DotaSense does not read or modify protected game memory, inject code, or alter
  Dota 2 binaries. Optional match-clock synchronization uses Valve's local Game
  State Integration feed.
- The app stores preferences under the normal Windows user profile. Removing the
  Scoop package can leave those preferences in place.

This bucket is maintained by DotaSense.

## Help

- [DotaSense setup and safety FAQ](https://dotasense.com/faq)
- [Overlay setup guide](https://dotasense.com/guides/overlay-setup)
- [Report a packaging problem](https://github.com/Shjabbour/scoop-dotasense/issues/new/choose)

DotaSense is an independent third-party project and is not affiliated with,
sponsored by, or endorsed by Valve Corporation.
