# FixSomeBits SlideShowScreenSaver

A slideshow screensaver for Windows, written in [AutoIt](https://www.autoitscript.com/).
It shows up to 20 slides, each with a background image, a picture, a two-line headline and a text.
Everything is embedded into a single `.scr` file. The slides are kept in exchangeable slide sets
(folders `data_<name>`, see [docs/VARIANTS.md](docs/VARIANTS.md)). The repository contains the slide set
**The Solar System**: the Sun, the eight planets, the Moon and Pluto, with short facts in English.

![Slide "Earth" of the slide set The Solar System](docs/screenshots/slide_earth.jpg)

- Soft fades or a crossfade between the slides. The fades are time based and take the same time on every computer.
- Sharp text and pictures at every resolution (Full HD, 4K, ...).
- Screens that are not 16:9 (16:10, 4:3, 21:9) get borders in a selectable color, or the slide is stretched.
- Five modes for several monitors, including a slide that moves slowly across all monitors.
- A settings dialog in 16 languages, with tooltips. It follows the Windows display language, or you choose the
  language yourself. User settings are saved per Windows user.
- Slides are found automatically. To add a slide, create a folder and compile. The code stays unchanged.

SlideShowScreenSaver is part of the [FixSomeBits ScreenSaverPack](https://github.com/fixsomebits/ScreenSaverPack),
which installs all FixSomeBits screen savers with one setup.

License: **GPL-3.0-or-later** with additional terms (attribution), see [LICENSE](LICENSE) and [NOTICE](NOTICE).
fixsomebits is a private, non-commercial hobby project - [www.fixsomebits.net](https://www.fixsomebits.net).

---

## Contents

1. [Origin](#1-origin)
2. [Requirements](#2-requirements)
3. [Project structure](#3-project-structure)
4. [Building](#4-building)
5. [Installation](#5-installation)
6. [Command line](#6-command-line)
7. [Settings](#7-settings)
8. [Slides](#8-slides)
9. [Display, several monitors, transitions](#9-display-several-monitors-transitions)
10. [Testing and troubleshooting](#10-testing-and-troubleshooting)
11. [Technical notes](#11-technical-notes)
12. [License, trademarks, credits](#12-license-trademarks-credits)

---

## 1. Origin

SlideShowScreenSaver was written by Markus Debus in 2021 and revised and extended in 2026, partly with AI assistance.
All changes are listed in [CHANGELOG.md](CHANGELOG.md).

## 2. Requirements

**Running**
- Windows 10 or 11 is recommended. Windows 8/8.1 should work.
- Windows 7 also works, but its preview in the screensaver dialog has no fades.
- The released `.scr` is a 64 bit program (64-bit Windows, x64 or ARM64). For own use the script can also be compiled
  as 32 bit (`UseX64=n`).

**Building**
- AutoIt 3.3.18 with [SciTE4AutoIt3](https://www.autoitscript.com/site/autoit-script-editor/). This provides
  AutoIt3Wrapper, Au3Check, Au3Stripper and Tidy.
- No other libraries are needed.

## 3. Project structure

```
SlideShowScreenSaver.au3     source code
SlideShowScreenSaver.ico     program icon
install.cmd, uninstall.cmd   installation and removal of the compiled .scr (see 5.)
installer/                   Inno Setup script of the setup and its texts (see 4.)
lang/<code>.txt              languages of the settings dialog (embedded, see 9.)
data_solarsystem/            slide set "The Solar System" (12 slides, see 8.)
data_<name>/                 further slide variants (see docs/VARIANTS.md)
data_local_<name>/           your own slide sets that must not be published (not in the repository)
data/                        the ACTIVE slide set that is compiled - a renamed or copied variant (not in the repository)
    default/                 default slide (also the fallback for every missing part of a slide)
        background.jpg       default background - MANDATORY
        picture.jpg          default picture
        lines.txt            default text
        settings.ini         global settings [Global] and default slide settings [Slide]
        name.ini             name in the Windows screensaver dialog (optional, otherwise the file name;
                             format see docs/VARIANTS.md)
    slide1/ ... slide20/     the slides (see 8.)
        background.jpg       own background
        picture.jpg          picture
        lines.txt            headline and text
        settings.ini         slide settings [Slide] (only the values that differ from the default)
docs/                        VARIANTS.md (slide variants), screenshots
tools/                       make_solarsystem.py (creates the pictures of data_solarsystem),
                             check_lang.py (checks the language files)
CHANGELOG.md                 changes of every version
LICENSE, NOTICE              license (GPL-3.0-or-later) and additional terms
```

**Choose a slide variant before the first build:** the screensaver always embeds the folder `data`. Rename or copy one
of the variant folders to `data`, e.g. `xcopy /e /i data_solarsystem data`. Without a `data` folder the screensaver has no
default background and shows nothing. More about the variants and how to add your own: [docs/VARIANTS.md](docs/VARIANTS.md).

## 4. Building

Open `SlideShowScreenSaver.au3` in SciTE and compile it with **Ctrl+F7**. The `#AutoIt3Wrapper` directives at the beginning
of the file handle the rest:

| Directive | Purpose |
|---|---|
| `UseX64=y` | Compiles as 64 bit, like all FixSomeBits screen savers. `UseX64=n` gives a 32 bit build for own use. |
| `Res_File_Add=...` | Embeds the slide files as `RT_RCDATA` resources. Missing files are skipped ("Skipping ..." in the build log, harmless). |
| `Res_Fileversion_AutoIncrement=y` | Increases the file version with every build. `Res_ProductVersion` is not increased automatically - keep it equal to the file version. |
| `Au3Check_Parameters=-d -w 1 ... -w 7` | Runs a strict syntax check. |
| `Run_Tidy`, `Run_Au3Stripper` | Formats the code and removes unused code. |
| `Run_After=...` | Deletes the temporary stripper file and renames `SlideShowScreenSaver.exe` to `SlideShowScreenSaver.scr`. An optional, commented line runs your own code signing tool. |

The default slide's `settings.ini` is embedded too. Set `Log=0` there before you build a release.

**Setup:** the release folder `dist\SlideShowScreenSaver-<version>\` (the content of the release ZIP: `.scr`, README,
CHANGELOG, LICENSE, NOTICE, install.cmd, uninstall.cmd) is packed into a setup with
[Inno Setup](https://jrsoftware.org/isinfo.php) 6.5 or later:
`ISCC.exe /DAppVersion=<version> installer\SlideShowScreenSaver.iss` creates
`dist\SlideShowScreenSaver-<version>-Setup.exe`. The options for code signing are described at the beginning of the
script.

## 5. Installation

**With the setup:** download `SlideShowScreenSaver-<version>-Setup.exe` from the
[latest release](https://github.com/fixsomebits/SlideShowScreenSaver/releases/latest) and run it. It installs the
screen saver for all users, can select it at the end and adds an uninstaller to *Settings > Apps*. The setup is
available in 15 European languages. Silent installation: `/VERYSILENT /SUPPRESSMSGBOXES`; the uninstaller keeps your
settings unless you agree or give `/DELETESETTINGS`.

**With the ZIP file:**

1. Unpack the release ZIP file (or put your own build next to `install.cmd`).
2. Run `install.cmd`. It asks for administrator rights, copies `SlideShowScreenSaver.scr` to
   `%SystemRoot%\System32` and opens the screen saver settings with SlideShowScreenSaver selected.
3. Click **Settings...** to adjust it.

Alternatively: right-click `SlideShowScreenSaver.scr` and choose **Install**. Or install it together with the other
FixSomeBits screen savers with the [ScreenSaverPack](https://github.com/fixsomebits/ScreenSaverPack).

If the Windows screen saver settings or SlideShowScreenSaver are still open, `install.cmd` and `uninstall.cmd` offer to
close them first. Otherwise the file is in use and the open window would show the old version.

To uninstall, run `uninstall.cmd`. It also offers to delete your settings.

Right-click menu of a `.scr` file:

| Entry | Does |
|---|---|
| **Test** | Runs the screensaver (`/s`). A double click does the same. |
| **Configure** | Opens the settings dialog (`/c`). |
| **Install** | Sets it as the screensaver. |

## 6. Command line

| Parameter | Mode |
|---|---|
| (none), `/c` | Settings dialog |
| `/c:hwnd`, `/c hwnd` | Settings dialog, modal to the Windows screensaver dialog |
| `/s` | Runs the screensaver |
| `/p hwnd` | Preview in the small monitor picture of the Windows screensaver dialog |

Only one instance per command line runs at a time. Upper/lower case and extra spaces do not matter.

## 7. Settings

### 7.1 Priority

1. **User settings from the settings dialog.** They are stored per Windows user in the registry under
   `HKCU\Software\fixsomebits\SlideShowScreenSaver`. Only values that differ from `settings.ini` are stored.
   The value `Language` holds the language chosen in the dialog (missing = automatic).
2. **Section `[Global]`** of `data/default/settings.ini`.
3. **Hard coded default values.**

Invalid values are ignored and replaced by the value of the next level. With `Log=1` they are written to the log.

### 7.2 Settings dialog

The settings dialog shows the name, the version, the copyright and the project page (a click opens it), plus these settings:

- **Slides**
  - display time, 5–60 s
  - random order
- **Transition**
  - fade in/out
  - crossfade
  - fade-in speed and fade-out speed: sliders from *slow* to *fast*, with the resulting duration in seconds
- **Displays**
  - several monitors (see 9.)
  - stretch slides on screens that are not 16:9
  - border color (Windows color picker)
- **Language**: *Automatic (Windows language)* or one of the 16 languages. The dialog switches to the new language
  at once and keeps the values entered so far; the language is saved with OK.

![Settings dialog](docs/screenshots/settings.png)

The buttons:
- **Defaults** shows the values of `settings.ini` again. When you then click OK, the user settings are removed.
  The language is kept.
- **OK** saves.
- **Cancel** discards the changes.

A setting that has no effect in the current combination is shown in gray. Its label keeps a tooltip that explains why.

### 7.3 Format of settings.ini

- Write one `key=value` per line. Spaces around the key, the `=` and the value are allowed.
- Key and section names are not case sensitive.
- Comments start with `;` and must be on their own line. A comment behind a value becomes part of the value.
- Colors are written as `0xAARRGGBB`, e.g. `0xFF000000` for black.
- The file can be UTF-8 (with or without BOM). Line endings can be CRLF, LF or CR.

### 7.4 Section [Global] (only in data/default/settings.ini)

| Key | Range | Default | Meaning |
|---|---|---|---|
| NextSpeed | 5–60 | 15 | Display time of each slide in seconds. Not used with MultiMonitor=4. |
| Animate | 0–1 | 0 | 1 = fade in/out, 0 = change instantly |
| SpeedIn | 5–30 | 5 | Fade-in speed, higher = faster: 5 = 2 s ... 30 = 0.5 s |
| SpeedOut | 5–30 | 5 | Fade-out speed, same scale |
| Random | 0–1 | 0 | 1 = random order (every slide once per round, never the same twice in a row) |
| Crossfade | 0–1 | 0 | 1 = fade the new slide in over the old one (needs Animate=1). Takes as long as fade-out plus fade-in. |
| BorderColor | color | 0xFF000000 | Color of the borders on screens that are not 16:9 |
| MultiMonitor | 0–4 | 2 | Several monitors, see 9. |
| Stretch | 0–1 | 0 | 1 = stretch the slide on screens that are not 16:9 instead of borders |
| Log | 0–1 | 0 | 1 = write a log file next to the `.scr` (development only) |

### 7.5 Section [Slide] (default slide and every slide)

All positions and sizes refer to the **1920x1080 design canvas** (pixels, 0/0 = top left corner).

| Key | Range | Default | Meaning |
|---|---|---|---|
| headlineposx / headlineposy | 0–1920 / 0–1080 | 120 / 230 | Top left corner of the first headline line |
| headlinesize | 6–200 | 45 | Font size of the headline in points |
| headlinefont | name | Verdana | Font name (Arial is used if the font is missing) |
| headlinespace | 0–1080 | 70 | Distance between the two headline lines |
| headlinecolor | color | 0xFFF38315 | Color of the headline |
| headlinestyle | 0–15 | 1 | 0 = regular, 1 = bold, 2 = italic, 4 = underline, 8 = strikeout (add the values) |
| textposx / textposy | 0–1920 / 0–1080 | 120 / 436 | Top left corner of the first text line (line 3 of lines.txt) |
| textsize | 6–200 | 28 | Font size of the text in points |
| textfont | name | Verdana | Font name |
| textspace | 0–1080 | 52 | Distance between two text lines |
| textcolor | color | 0xFF000000 | Color of the text |
| textstyle | 0–15 | 0 | See headlinestyle |
| picturecenterx / picturecentery | 0–1920 / 0–1080 | 1450 / 450 | Center of the picture |
| maxpicturewidth / maxpictureheight | 1–1920 / 1–1080 | 700 / 700 | Frame the picture is fitted into, keeping its aspect ratio |

A slide's `settings.ini` only needs the values that differ. Each key is looked up in this order:
the slide's `settings.ini`, then `data/default/settings.ini`, then the hard coded default.

## 8. Slides

**Which slides are shown** is found out automatically:
- Every folder `data/slide1` ... `data/slide20` is a slide if it contains at least **one** of these files:
  - `background.jpg`
  - `picture.jpg`
  - `lines.txt`
- Anything the slide does not contain is taken from the default slide.
- A folder that only contains a `settings.ini`, or an empty folder, is ignored.
- Gaps are allowed: `slide1`, `slide2` and `slide5` give 3 slides.
- If there is no slide folder at all, the default slide is shown.

**How it works:** The `Res_File_Add` lines contain fixed slots for slide1 ... slide20. At startup the screensaver checks
which resources are in the `.scr` (`_DetectSlides`). For more than 20 slides, add the lines for slide21 ... and increase
`$MAX_SLIDES`.

**Content**
- Backgrounds should be 1920x1080, the size of the 16:9 design canvas.
- `lines.txt`: lines 1 and 2 are the headline, line 3 and the following lines are the text.
  - An empty file (0 bytes) uses the default text.
  - A file with only empty lines shows no text.
- Encoding of `lines.txt`: UTF-8 (with or without BOM) is preferred. UTF-16 with BOM works too. ANSI works only with a
  matching code page.
- To hide the default picture on one slide, set `maxpicturewidth=1` and `maxpictureheight=1` in that slide's
  `settings.ini`.
- Font sizes are in points. The size in pixels depends on the DPI stored in the background image
  (pixels = points × dpi / 72).

**Included slide set: The Solar System** (`data_solarsystem`)
- 12 slides: an overview, the Sun, Mercury, Venus, Earth, the Moon, Mars, Jupiter, Saturn, Uranus, Neptune and Pluto.
  Slide 1 has no own picture and uses the overview of the default slide.
- Dark starry background with light text. Every picture contains exactly the part of the background it covers
  (x 1100-1800, y 100-800 on the design canvas: center 1450/450, frame 700x700), so its edge is invisible.
- The pictures are computer generated by `tools/make_solarsystem.py` (Python 3 with numpy, opencv-python, Pillow and
  global-land-mask): `python3 tools/make_solarsystem.py` writes them into `data_solarsystem`. The texts (`lines.txt`),
  `settings.ini`, `name.ini` and `variant.txt` are normal files of the slide set.

## 9. Display, several monitors, transitions

**Scaling**
- Every slide is drawn once per distinct monitor resolution, directly in that resolution.
- `Stretch=0` scales the canvas uniformly and centers it. The free area gets the `BorderColor`.
- `Stretch=1` stretches the slide to the whole screen.
- The program is DPI aware (per monitor v2).

**MultiMonitor**

| Value | Mode |
|---|---|
| 0 | Primary monitor only; the other monitors stay black |
| 1 | The same slide on all monitors |
| 2 | Different slides on the monitors at the same time (default) |
| 3 | One monitor at a time: with every change the slide moves to the next monitor, from left to right. With crossfade, the old slide fades out while the new one fades in. |
| 4 | The slide moves slowly across all monitors and back, at 120 pixels per second on every computer, regardless of the refresh rate. The next slide appears at every turning point. NextSpeed is not used. |

- **Mode 4, where the slide moves:** The slide stays inside the vertical band that all monitors cover, so it is never
  cut off. Where that band lies depends on the monitor arrangement in the Windows display settings. If monitors of
  different height should show the slide in their middle, align the monitors' **centers** there.
- **Mode 4, fallback to mode 3:** In these cases mode 3 is used instead:
  - the monitors are not side by side
  - their common height is too small
  - their resolutions differ a lot (e.g. 4K next to Full HD)
- **Single monitor:** With only one monitor, and in the preview, modes 3 and 4 work like mode 0.

**Transitions**
- `Animate=1`: the old slide fades out to black, then the new slide fades in.
- With `Crossfade=1`, the new slide is faded in directly over the old one.
- The fades follow a soft curve (smoothstep: slow start, fastest in the middle, slow end).
- Any input ends the screensaver at once.

**Languages:** The settings dialog is available in Čeština, Dansk, Deutsch, English, Español, Français, Italiano,
Nederlands, Norsk, Polski, Português, Română, Русский, Suomi, Svenska and Українська. With *Automatic* it uses the
Windows display language, or English if that language is not available. The texts on the slides are not translated.

The texts are in `lang/<code>.txt` (`key=value`, UTF-8, `\n` = line break) and are embedded into the `.scr`. Keys
that are missing in a language file are taken from `en.txt`. To add a language:

1. Copy `lang/en.txt` to `lang/<code>.txt` (two-letter ISO 639-1 code, e.g. `hu`) and translate the values.
2. Add a line `#AutoIt3Wrapper_Res_File_Add=lang\<code>.txt, RT_RCDATA, LANG_<CODE>, 0` at the top of the script,
   add the code to `$LANG_CODES` and its Windows language id to `_LangDetect`.
3. Run `python3 tools/check_lang.py` to check for missing keys and line breaks, then compile.

## 10. Testing and troubleshooting

- Set `Log=1` in `data/default/settings.ini` and compile. Every start then writes a log file `SlideShowScreenSaver<time>.log`
  next to the `.scr`.
- Run the `.scr` **from the build folder**: `SlideShowScreenSaver.scr /c` or `SlideShowScreenSaver.scr /s`. From
  `C:\Windows\System32` no log can be written, because the folder is protected.
- To reset the user settings, click **Defaults** and then **OK** in the dialog, or delete the registry key
  `HKCU\Software\fixsomebits\SlideShowScreenSaver`.

## 11. Technical notes

- **Rendering:** GDI+ renders each slide once per resolution into an HBITMAP. The slide windows are layered windows
  (`UpdateLayeredWindow`), so a fade only changes the alpha value.
- **Shared memory DC:** Monitors that show the same bitmap share one memory DC, because a bitmap can only be
  selected into one DC at a time.
- **Moving slide:** Each frame waits for the next screen refresh (`DwmFlush`). The position is calculated from the
  time. Only the window position changes, and there is no mouse-move event on the moving window.
- **Preview** (`/p`, Windows 8+): layered popup windows are attached with `SetParent` on purpose. Real child windows
  made the Windows screensaver dialog very slow.
- **Input:** Any key, mouse move or click ends the screensaver. Input in the first second after the start is ignored.

## 12. License, trademarks, credits

- **License:** GPL-3.0-or-later. See [LICENSE](LICENSE), plus the additional terms and permissions under section 7 in
  [NOTICE](NOTICE):
  - keep the author attribution ("Based on FixSomeBits SlideShowScreenSaver by Markus Debus")
  - mark modified versions as changed
  - permission to combine the program with the AutoIt runtime
- **Contact:** info@fixsomebits.net - [www.fixsomebits.net](https://www.fixsomebits.net)
- **Source code:** Markus Debus (see 1.).
- **Third party code:** none. Earlier versions used code from the AutoIt forum by SmOke_N, Zedna/guinness and
  ResNullius/MrCreatoR. It was replaced by own code before publication. Thanks to these authors for the ideas.
- **Icon:** created for this project, under the same license.
- **Slide variants:** each `data_<name>` folder states its origin and license in `variant.txt`.
- **The Solar System:** computer-generated illustrations (`tools/make_solarsystem.py`) and texts written for this
  project. The coastlines of the Earth come from the land mask of the Python package
  [global-land-mask](https://github.com/toddkarin/global-land-mask) (MIT license), based on the GLOBE elevation data
  of NOAA (public domain).
