# ClockOS

ClockOS installs and updates the software running on the Raspberry Pi.

## Managed projects

- [TouchKio](https://github.com/leukipp/touchkio)
- [MagicMirror](https://github.com/MagicMirrorOrg/MagicMirror)
- [Linux Voice Assistant](https://github.com/OHF-Voice/linux-voice-assistant)

## Install

```bash
git clone https://github.com/themasteroflinux/ClockOS.git
cd ClockOS
chmod +x install.sh update.sh scripts/*.sh
./install.sh
```

## Update

```bash
cd ~/ClockOS
git pull --ff-only
chmod +x install.sh update.sh scripts/*.sh
./update.sh
```

The updater uses TouchKio's official update installer, preserves local MagicMirror changes while pulling updates, and installs Linux Voice Assistant dependencies inside its existing `.venv`.

## User systemd services

The `services/` directory contains the user service units for:

- `magicmirror.service`
- `nabu.service` (Linux Voice Assistant)
- `touchkio.service`

After updating, ClockOS restarts MagicMirror and Linux Voice Assistant if their user services are already running. TouchKio's official updater handles restarting its service.

Run ClockOS as the `pi` user, not with `sudo`, so it can access that user's systemd manager.
