# App icon

A receipt torn into two shares, with the total in red. The background is the
oat of a light paper bag, and black in dark mode on iOS.

| File | Used for |
| --- | --- |
| `draw_icon.py` | Source of the drawing; writes the SVG files |
| `icon.*` | iOS, older Android versions, web and desktop |
| `icon_dark.*` | iOS in dark mode, and in gray for tinted icons |
| `foreground.*` | Android adaptive icon, on a plain oat background |
| `monochrome.*` | Themed icon on Android 13 and later |
| `play_store.png` | Store listing (512 px); upload it by hand in Play Console |

## Change it

Edit `draw_icon.py`, then run this. It needs `rsvg-convert`
(`brew install librsvg`).

```sh
cd assets/app_icon
python3 draw_icon.py
for name in icon icon_dark foreground monochrome; do
  rsvg-convert -w 1024 -h 1024 $name.svg -o $name.png
done
rsvg-convert -w 512 -h 512 icon.svg -o play_store.png
cd ../..
fvm dart run flutter_launcher_icons
```

If the background color changes, change it in `flutter_launcher_icons.yaml`
too.
