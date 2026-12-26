# Space Glass

Minimal Conky widgets for Ubuntu: clock, weather, system rings, CPU temperature and network speeds.

![Preview](screenshots/preview.png)

Designed on Ubuntu 26.04 at 1920×1080.

## Install

Download the `.deb` from Releases, then:

```bash
sudo apt install ./space-glass_1.0.0_all.deb
space-glass setup
space-glass start
```

`setup` also starts the widgets 30 seconds after each login. Use `space-glass stop` or `space-glass remove` to undo. Remove any other Conky autostart entries to avoid duplicates.

## Optional extras (not included)

- [Doto font](https://fonts.google.com/specimen/Doto)
- [Candy Icons](https://github.com/EliverLara/candy-icons)
- [GNOME Notches](https://github.com/xshys/GNOME-Notches)
- An astronaut and jellyfish wallpaper (artwork belongs to its creator)

## Notes

- Weather comes from wttr.in, which estimates your location from your IP address.
- One test laptop became unresponsive when widgets started right after login. The startup delay is a workaround; the cause is not confirmed.

## Build

```bash
./build.sh
```

## Quick install

```bash
wget https://github.com/nikhilmb002/ubuntu-desktop-styles/releases/download/space-glass-v1.0.0/space-glass_1.0.0_all.deb
sudo apt install ./space-glass_1.0.0_all.deb
space-glass setup
space-glass start
```
