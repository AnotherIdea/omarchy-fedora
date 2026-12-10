# Omarchy 4.6 on Fedora

Upstream tag: `v4.6.1` (Quattro RS). The tree is `~/.local/share/omarchy`.
`/usr/share/omarchy` is not installed. Nothing here needs root.

Entry on a new machine: `~/.config/hypr/hyprland.lua`, copied by `install.sh` only when that file is absent. An existing file is left alone.

Fedora changes in this tree:

- `default/hypr/paths.lua` falls back to `~/.local/share/omarchy`.
- `default/hypr/autostart.lua` starts the shell, `omarchy-hyprland-software-rendering`, and `hyprland-session.service`. It does not run the Arch provisioners, `omarchy-browser-prewarm.service`, `powerprofilesctl`, the clamshell monitor watcher, or `omarchy-drive-automount`. It sets `GTK_IM_MODULE=simple`. If `~/.local/bin/herdr` exists, it starts `herdr server`.
- `bin/omarchy-launch-files` and `bin/omarchy-launch-files-cwd` launch `folio` when installed (built from source by `install.sh` against Fedora's Qt 6.11), and fall back to `nautilus` otherwise.
- `bin/omarchy-powerprofiles-list` and `bin/omarchy-powerprofiles-set` talk to `tuned-ppd` over D-Bus when `powerprofilesctl` is absent.
- `bin/omarchy-system` logout uses `loginctl terminate-session` when GDM did not start `wayland-wm@`.
- `bin/omarchy-inotifywait` uses `inotifywait` when `inotify-tools` is installed, otherwise it idles.
- `bin/omarchy-launch-screensaver`, `bin/omarchy-system-lock`, `bin/omarchy-debug-idle`, and `shell/plugins/services/idle/Service.qml` use `~/.local/share/omarchy/lib/omarchy-screensaver/omarchy-screensaver` instead of `/usr/lib/omarchy-screensaver/omarchy-screensaver`.
- The keyboard-layout widget skips `xkbcli` when that binary is absent.
- The power-profile menu reads the active profile from `omarchy-powerprofiles-list`.

`socat` is the Fedora package. `omarchy-screensaver` 1.3.1-1 is downloaded by `install.sh` into `lib/omarchy-screensaver/` (no Fedora package). `folio` `v0.8.7` is compiled from source by `install.sh` into `~/.local` and linked into `bin/folio`. `power-profiles-daemon` and TLP are refused.

Session configs rewritten on each run: `monitors.lua`, `input.lua`, `bindings.lua`, `autostart.lua`.
Personal files kept untouched on the machine: `shell.json`, `plugins/`, `branding/`, and extra local Hyprland rules.
