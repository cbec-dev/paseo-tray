# paseo-tray

System tray icon for the Paseo daemon (`paseo.service`) and Paseo Desktop AppImage on Linux (KDE Plasma / PyQt6).

## Features

- Shows Paseo daemon health/status with a colored status dot on the tray icon (green = running, yellow = starting/unresponsive, red = stopped).
- Left-click to open Paseo Desktop, or focus the existing window via KWin if it is already running.
- Guards against rapid/double clicks opening duplicate windows while the AppImage is starting up.
- Context menu to open Paseo, start/restart/stop `paseo.service`, view `journalctl` logs in Konsole, or quit the tray.
- Single-instance lock (`$XDG_RUNTIME_DIR/paseo-tray.lock`).

## Requirements

- Python 3 with `PyQt6`
- `systemd` user service `paseo.service`
- Paseo Desktop AppImage at `~/AppImages/paseo.appimage` and icon at `~/AppImages/.icons/paseo`
- `qdbus6` (KDE Plasma / KWin) for focusing an already-open window
- `konsole` (optional, for the "View logs" menu action)

## Install

```bash
./install.sh
```

This symlinks `paseo-tray` into `~/.local/bin/paseo-tray` and installs the autostart entry at `~/.config/autostart/paseo-tray.desktop`.
