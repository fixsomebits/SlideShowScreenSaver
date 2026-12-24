# Slide variants

SlideShowScreenSaver embeds its slides into the exe when it is compiled. The slides are always read from the folder `data`
next to `SlideShowScreenSaver.au3`. The repository can contain several **variants** of this folder; you choose one before
compiling by renaming (or copying) it to `data`. The source code does not change.

Every variant is a folder `data_<name>` in the repository and describes itself (name, author, license, origin of the
pictures) in its file `variant.txt`.

The folder `data` itself is not part of the repository (`.gitignore`), so the variants stay unchanged.

## Choosing a variant

```
ren data_<name> data         (or: xcopy /e /i data_<name> data)
```

Then compile `SlideShowScreenSaver.au3` (README.md, chapter 4). To switch, rename `data` back to its variant name (or delete the
copy) and rename the next variant to `data`. Copying is safer: the variant folders stay untouched and edits in `data` do
not end up in a variant by accident.

## Structure of a variant

```
data_<name>/
    variant.txt               name, description, author, license, origin of the pictures (not embedded)
    default/
        background.jpg        default background - MANDATORY
        picture.jpg           default picture
        lines.txt             default text
        settings.ini          global settings [Global] and default slide settings [Slide]
        name.ini              name in the Windows screensaver dialog (optional, see below)
    slide1/ ... slide20/      the slides: picture.jpg, lines.txt, optionally background.jpg and settings.ini
```

See README.md, chapters 7 and 8, for the settings and the slide files.

`name.ini` is embedded as a string table by AutoIt3Wrapper. It needs one section per language id; `[0]` (language
neutral) is used for every Windows language:

```
[0]
1=SlideShowScreenSaver
```

Without this file, or in another format (AutoIt3Wrapper then reports "string file did not contain valid input"),
Windows shows the file name of the `.scr` in its screensaver dialog.

## Included variants

| Folder | Content |
|---|---|
| `data_solarsystem` | The Solar System - the Sun, the eight planets, the Moon and Pluto (12 slides, English) |

## Adding a new variant

1. Copy an existing variant (or create the folder) as `data_<name>` (lower case, no spaces, e.g. `data_space`, `data_cars`).
2. Edit `variant.txt`: name, description, author, license and the origin of the pictures.
3. Replace the slides. Pictures: 4:3 landscape, at least 1600 x 1200 pixels, JPEG; no logos, brand names or readable
   text, no copyrighted characters or artwork. Remove all metadata.
4. Test it: copy the folder to `data`, compile, run `SlideShowScreenSaver.scr /s`.
5. Content of a variant that is published in the repository must be under
   GPL-3.0-or-later or a compatible free license (e.g. CC0 or CC BY), stated in `variant.txt`.

Slide sets for your own use only (company slides, private photos) should be named `data_local_<name>`. These folders are
excluded in `.gitignore` and are never published by accident.
