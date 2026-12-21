# Changelog

## 2026-12-21: moving backgrounds, solid windows, editor colours

New
- **Background intros** for all 9 wallpapers, in `backgrounds/intros/`: each panel starts dark, the windows onto the city switch on one by one, then the room fades up. Six seconds, silent, ending on the exact still. Omarchy plays one at login, when you switch to the theme, and when you pick that wallpaper.
- **Looping backgrounds** for all 9 wallpapers, in `backgrounds/loops/`: a few of the city windows dim and come back at random; only lights inside each panel's window move, so hair and clothes stay still. Ten to twelve seconds, starting on the exact still and joining up without a jump. Omarchy pauses them on battery and when animations are off.
- **Solid windows** (`hyprland.lua`): terminals and the apps Omarchy makes slightly see-through stay solid, so the desktop never shows through the ink. The window borders are unchanged. Your own `looknfeel.lua` and the Glassy toggle still win.
- **Neovim colours** (`neovim.lua`): Omarchy's aether scheme with this palette, and syntax in a few inks.
- **VS Code colours** (`vscode-theme.json`): the same syntax inks over Omarchy's generated interface colours.
- **iPhone pictures** (`iphone-panels/`): square panels for the La Maison iPhone widget.

The syntax inks: plain code in ink, keywords in lamp orange, functions in indigo, strings in sepia, numbers and constants in stamp red, comments muted and italic, type names in bold ink, brackets and operators in faded ink. Each reads at 4.5:1 or more on the ink.
- **Neovim, Lua files:** table braces `{ }` are faded ink like other brackets, not indigo like function calls.

Tested
- **Theme switch:** Omarchy's own `omarchy-theme-set`, run headless on the theme as `omarchy theme install` clones it and as a linked copy. Installed: the VS Code colours, all intros, loops and stills are kept, and the two `.lua` files are replaced by generated ones. Linked: all files are kept.
- **Intros:** Omarchy's intro lookup finds the matching clip for every wallpaper.
- **Clips:** every clip decoded through mpv (libmpv, the library Omarchy's player OWE decodes with). All are H.264, BT.709 tagged, without B-frames; each loop has one keyframe and plays through twice without error. The frame that meets the still (an intro's last, a loop's first) matches it at least as closely as the still encoded on its own does. A loop's last frame differs from its first by at most 5 colour levels on one pixel in a thousand: the change the single keyframe brings, which a higher-quality encode does not remove.
- **Windows:** Omarchy's Hyprland startup loaded in Lua with the theme in place, the way Omarchy's own tests load it: terminals and Nautilus are solid (98.5% see-through without the theme), the borders are lamp orange, and the Glassy toggle still wins.
- **Neovim:** LazyVim with the theme linked as `lua/plugins/theme.lua`, as Omarchy links it, on Neovim 0.13: the aether scheme loads and Treesitter colours keywords, functions, strings, numbers, constants, parameters, comments, operators and brackets as listed above.
- **VS Code:** VS Code 1.151 with the theme installed by Omarchy's `omarchy-theme-set-vscode`.
- **Palette:** `omarchy agent look theme` reports no problems.
- Not tested: playback inside Omarchy's player itself on a desktop, and Hyprland itself, as neither can run here.

Notes
- `omarchy theme install` leaves out `.lua` files, so the solid windows and Neovim colours only load from a copy you link yourself. The README shows how.
- With the 20-minute wallpaper timer, an intro plays at each change. `omarchy theme bg intro disable` keeps the stills only.
- The clips add about 10 MB to the repository.
- Checked against Omarchy 4.6.1 and its main branch.
