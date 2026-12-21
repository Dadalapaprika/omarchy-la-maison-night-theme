# La Maison Night, a theme for Omarchy

Lamp orange on ink, for the evening. The wallpapers are manga panels of a software factory, each framed on plain paper so windows sit on a calm page.

![La Maison Night](preview.png)

## Install

```bash
omarchy theme install https://github.com/Dadalapaprika/omarchy-la-maison-night-theme
```

This gives you the colours, the wallpapers with their moving backgrounds, and the VS Code colours. Omarchy leaves two files out of themes installed this way, because Lua files can run code: the solid windows and the Neovim colours. To have those too, keep your own copy and link it in place of the installed folder:

```bash
git clone https://github.com/Dadalapaprika/omarchy-la-maison-night-theme ~/Work/omarchy-la-maison-night-theme
rm -rf ~/.config/omarchy/themes/la-maison-night
ln -s ~/Work/omarchy-la-maison-night-theme ~/.config/omarchy/themes/la-maison-night
omarchy theme set la-maison-night
```

The theme looks best with window gaps on, so the ink shows round each window.

Its other half is [La Maison Light](https://github.com/Dadalapaprika/omarchy-la-maison-light-theme). Two optional timers, a new wallpaper every 20 minutes and Light by day with Night after 18:00, are in [omarchy-la-maison](https://github.com/Dadalapaprika/omarchy-la-maison).

## What is in it

- **Colours** (`colors.toml`): Omarchy draws the terminals, the bar and menus, the lock screen, the boot splash, the app icons, btop, the browser and the keyboard backlight from these.
- **Wallpapers** (`backgrounds/`): each panel has an intro and a loop of its own.
  - Intros (`backgrounds/intros/`), six seconds: each panel starts dark, its city windows and lamps switch on one by one, then the room fades up. One plays when you log in, switch to the theme, or pick that wallpaper.
  - Loops (`backgrounds/loops/`), ten to twelve seconds: a few of the city windows dim and come back at random. They play behind your windows, and pause on battery and when animations are off.
  - With the 20-minute wallpaper timer, an intro plays at each change. To keep the still pictures only, run `omarchy theme bg intro disable`; turning animations off stops the loops too.
- **Solid windows** (`hyprland.lua`): Omarchy makes terminals and a few apps slightly see-through, which lets the desktop show through the ink. This keeps them solid and sets the window borders. Your own `looknfeel.lua` and the Glassy toggle still win.
- **Editors** (`neovim.lua`, `vscode-theme.json`): code in a few inks instead of a rainbow. Plain code in ink, keywords in lamp orange, functions in indigo, strings in sepia, numbers and constants in stamp red, comments muted and italic, type names in bold ink, brackets and operators in faded ink. Every colour reads at 4.5:1 or more on the ink.
- **iPhone pictures** (`iphone-panels/`): square panels that the La Maison iPhone widget loads.

## Rights

The pictures and moving backgrounds are the author's own. No licence is given yet: ask before reusing them.
