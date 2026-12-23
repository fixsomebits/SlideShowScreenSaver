; SPDX-License-Identifier: GPL-3.0-or-later
; CITROScreenSaver - Copyright (C) 2021-2026 Markus Debus
; This program is free software under the GNU General Public License version 3 or later, with an additional term
; under section 7(b) (attribution) - see the files LICENSE and NOTICE.
#NoTrayIcon
#Region ;**** Directives created by AutoIt3Wrapper_GUI ****
#AutoIt3Wrapper_Icon=CITROScreenSaver.ico
#AutoIt3Wrapper_Outfile=CITROScreenSaver.exe
;UseX64=n - compile as 32 bit:
;  - a 32 bit .scr runs on 32 bit and 64 bit Windows, a 64 bit build would bring no advantage for a screensaver
;  - the program has only been tested as 32 bit (the DllCall types and structures are written 64 bit safe, but a 64 bit
;    build has not been tested)
#AutoIt3Wrapper_UseX64=n
#AutoIt3Wrapper_Res_Description=CITROScreenSaver - slideshow screensaver for Windows
#AutoIt3Wrapper_Res_Fileversion=1.0.0.278
#AutoIt3Wrapper_Res_Fileversion_AutoIncrement=y
#AutoIt3Wrapper_Res_ProductVersion=1.0.0.278
#AutoIt3Wrapper_Res_ProductName=CITROScreenSaver 2026
#AutoIt3Wrapper_Res_CompanyName=CITRO Computer
#AutoIt3Wrapper_Res_LegalCopyright=(c) 2021-2026 Markus Debus, CITRO Computer
#AutoIt3Wrapper_Res_Language=1031

;--- slide resources: the default slide and the slots slide1..slide20 ($MAX_SLIDES) - do NOT edit for new slides:
;    missing files are skipped by AutoIt3Wrapper, the screensaver finds out at startup which slides exist (_DetectSlides)
;    (more than 20 slides: add lines for slide21.. here and increase $MAX_SLIDES)
;--- display name in the Windows screensaver dialog (string IDS_DESCRIPTION = 1), see data\default\name.ini - without this
;    file Windows shows the file name of the .scr
#AutoIt3Wrapper_Res_File_Add=data\default\name.ini, RT_STRING
#AutoIt3Wrapper_Res_File_Add=data\default\background.jpg, RT_RCDATA, JPG_0-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\default\picture.jpg, RT_RCDATA, JPG_0, 0
#AutoIt3Wrapper_Res_File_Add=data\default\lines.txt, RT_RCDATA, TXT_0, 0
#AutoIt3Wrapper_Res_File_Add=data\default\settings.ini, RT_RCDATA, SET_0, 0
#AutoIt3Wrapper_Res_File_Add=data\slide1\background.jpg, RT_RCDATA, JPG_1-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide1\picture.jpg, RT_RCDATA, JPG_1, 0
#AutoIt3Wrapper_Res_File_Add=data\slide1\lines.txt, RT_RCDATA, TXT_1, 0
#AutoIt3Wrapper_Res_File_Add=data\slide1\settings.ini, RT_RCDATA, SET_1, 0
#AutoIt3Wrapper_Res_File_Add=data\slide2\background.jpg, RT_RCDATA, JPG_2-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide2\picture.jpg, RT_RCDATA, JPG_2, 0
#AutoIt3Wrapper_Res_File_Add=data\slide2\lines.txt, RT_RCDATA, TXT_2, 0
#AutoIt3Wrapper_Res_File_Add=data\slide2\settings.ini, RT_RCDATA, SET_2, 0
#AutoIt3Wrapper_Res_File_Add=data\slide3\background.jpg, RT_RCDATA, JPG_3-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide3\picture.jpg, RT_RCDATA, JPG_3, 0
#AutoIt3Wrapper_Res_File_Add=data\slide3\lines.txt, RT_RCDATA, TXT_3, 0
#AutoIt3Wrapper_Res_File_Add=data\slide3\settings.ini, RT_RCDATA, SET_3, 0
#AutoIt3Wrapper_Res_File_Add=data\slide4\background.jpg, RT_RCDATA, JPG_4-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide4\picture.jpg, RT_RCDATA, JPG_4, 0
#AutoIt3Wrapper_Res_File_Add=data\slide4\lines.txt, RT_RCDATA, TXT_4, 0
#AutoIt3Wrapper_Res_File_Add=data\slide4\settings.ini, RT_RCDATA, SET_4, 0
#AutoIt3Wrapper_Res_File_Add=data\slide5\background.jpg, RT_RCDATA, JPG_5-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide5\picture.jpg, RT_RCDATA, JPG_5, 0
#AutoIt3Wrapper_Res_File_Add=data\slide5\lines.txt, RT_RCDATA, TXT_5, 0
#AutoIt3Wrapper_Res_File_Add=data\slide5\settings.ini, RT_RCDATA, SET_5, 0
#AutoIt3Wrapper_Res_File_Add=data\slide6\background.jpg, RT_RCDATA, JPG_6-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide6\picture.jpg, RT_RCDATA, JPG_6, 0
#AutoIt3Wrapper_Res_File_Add=data\slide6\lines.txt, RT_RCDATA, TXT_6, 0
#AutoIt3Wrapper_Res_File_Add=data\slide6\settings.ini, RT_RCDATA, SET_6, 0
#AutoIt3Wrapper_Res_File_Add=data\slide7\background.jpg, RT_RCDATA, JPG_7-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide7\picture.jpg, RT_RCDATA, JPG_7, 0
#AutoIt3Wrapper_Res_File_Add=data\slide7\lines.txt, RT_RCDATA, TXT_7, 0
#AutoIt3Wrapper_Res_File_Add=data\slide7\settings.ini, RT_RCDATA, SET_7, 0
#AutoIt3Wrapper_Res_File_Add=data\slide8\background.jpg, RT_RCDATA, JPG_8-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide8\picture.jpg, RT_RCDATA, JPG_8, 0
#AutoIt3Wrapper_Res_File_Add=data\slide8\lines.txt, RT_RCDATA, TXT_8, 0
#AutoIt3Wrapper_Res_File_Add=data\slide8\settings.ini, RT_RCDATA, SET_8, 0
#AutoIt3Wrapper_Res_File_Add=data\slide9\background.jpg, RT_RCDATA, JPG_9-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide9\picture.jpg, RT_RCDATA, JPG_9, 0
#AutoIt3Wrapper_Res_File_Add=data\slide9\lines.txt, RT_RCDATA, TXT_9, 0
#AutoIt3Wrapper_Res_File_Add=data\slide9\settings.ini, RT_RCDATA, SET_9, 0
#AutoIt3Wrapper_Res_File_Add=data\slide10\background.jpg, RT_RCDATA, JPG_10-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide10\picture.jpg, RT_RCDATA, JPG_10, 0
#AutoIt3Wrapper_Res_File_Add=data\slide10\lines.txt, RT_RCDATA, TXT_10, 0
#AutoIt3Wrapper_Res_File_Add=data\slide10\settings.ini, RT_RCDATA, SET_10, 0
#AutoIt3Wrapper_Res_File_Add=data\slide11\background.jpg, RT_RCDATA, JPG_11-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide11\picture.jpg, RT_RCDATA, JPG_11, 0
#AutoIt3Wrapper_Res_File_Add=data\slide11\lines.txt, RT_RCDATA, TXT_11, 0
#AutoIt3Wrapper_Res_File_Add=data\slide11\settings.ini, RT_RCDATA, SET_11, 0
#AutoIt3Wrapper_Res_File_Add=data\slide12\background.jpg, RT_RCDATA, JPG_12-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide12\picture.jpg, RT_RCDATA, JPG_12, 0
#AutoIt3Wrapper_Res_File_Add=data\slide12\lines.txt, RT_RCDATA, TXT_12, 0
#AutoIt3Wrapper_Res_File_Add=data\slide12\settings.ini, RT_RCDATA, SET_12, 0
#AutoIt3Wrapper_Res_File_Add=data\slide13\background.jpg, RT_RCDATA, JPG_13-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide13\picture.jpg, RT_RCDATA, JPG_13, 0
#AutoIt3Wrapper_Res_File_Add=data\slide13\lines.txt, RT_RCDATA, TXT_13, 0
#AutoIt3Wrapper_Res_File_Add=data\slide13\settings.ini, RT_RCDATA, SET_13, 0
#AutoIt3Wrapper_Res_File_Add=data\slide14\background.jpg, RT_RCDATA, JPG_14-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide14\picture.jpg, RT_RCDATA, JPG_14, 0
#AutoIt3Wrapper_Res_File_Add=data\slide14\lines.txt, RT_RCDATA, TXT_14, 0
#AutoIt3Wrapper_Res_File_Add=data\slide14\settings.ini, RT_RCDATA, SET_14, 0
#AutoIt3Wrapper_Res_File_Add=data\slide15\background.jpg, RT_RCDATA, JPG_15-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide15\picture.jpg, RT_RCDATA, JPG_15, 0
#AutoIt3Wrapper_Res_File_Add=data\slide15\lines.txt, RT_RCDATA, TXT_15, 0
#AutoIt3Wrapper_Res_File_Add=data\slide15\settings.ini, RT_RCDATA, SET_15, 0
#AutoIt3Wrapper_Res_File_Add=data\slide16\background.jpg, RT_RCDATA, JPG_16-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide16\picture.jpg, RT_RCDATA, JPG_16, 0
#AutoIt3Wrapper_Res_File_Add=data\slide16\lines.txt, RT_RCDATA, TXT_16, 0
#AutoIt3Wrapper_Res_File_Add=data\slide16\settings.ini, RT_RCDATA, SET_16, 0
#AutoIt3Wrapper_Res_File_Add=data\slide17\background.jpg, RT_RCDATA, JPG_17-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide17\picture.jpg, RT_RCDATA, JPG_17, 0
#AutoIt3Wrapper_Res_File_Add=data\slide17\lines.txt, RT_RCDATA, TXT_17, 0
#AutoIt3Wrapper_Res_File_Add=data\slide17\settings.ini, RT_RCDATA, SET_17, 0
#AutoIt3Wrapper_Res_File_Add=data\slide18\background.jpg, RT_RCDATA, JPG_18-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide18\picture.jpg, RT_RCDATA, JPG_18, 0
#AutoIt3Wrapper_Res_File_Add=data\slide18\lines.txt, RT_RCDATA, TXT_18, 0
#AutoIt3Wrapper_Res_File_Add=data\slide18\settings.ini, RT_RCDATA, SET_18, 0
#AutoIt3Wrapper_Res_File_Add=data\slide19\background.jpg, RT_RCDATA, JPG_19-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide19\picture.jpg, RT_RCDATA, JPG_19, 0
#AutoIt3Wrapper_Res_File_Add=data\slide19\lines.txt, RT_RCDATA, TXT_19, 0
#AutoIt3Wrapper_Res_File_Add=data\slide19\settings.ini, RT_RCDATA, SET_19, 0
#AutoIt3Wrapper_Res_File_Add=data\slide20\background.jpg, RT_RCDATA, JPG_20-BG, 0
#AutoIt3Wrapper_Res_File_Add=data\slide20\picture.jpg, RT_RCDATA, JPG_20, 0
#AutoIt3Wrapper_Res_File_Add=data\slide20\lines.txt, RT_RCDATA, TXT_20, 0
#AutoIt3Wrapper_Res_File_Add=data\slide20\settings.ini, RT_RCDATA, SET_20, 0

#AutoIt3Wrapper_Run_After=del "%scriptfile%_stripped.au3"
;optional code signing of the exe before it is renamed - remove the ";" and set the path of your own signing tool, e.g.
;#AutoIt3Wrapper_Run_After="C:\path\to\your\signtool-wrapper.exe" "%out%"
#AutoIt3Wrapper_Run_After=move /y "%out%" "CITROScreenSaver.scr"
#AutoIt3Wrapper_Run_Tidy=y
#AutoIt3Wrapper_Run_Au3Stripper=y
#AutoIt3Wrapper_Au3Check_Parameters=-d -w 1 -w 2 -w 3 -w 4 -w 5 -w 6 -w 7
#EndRegion ;**** Directives created by AutoIt3Wrapper_GUI ****
;Version directives: Res_ProductVersion must always be the same as Res_Fileversion - raise both together.
;Res_Fileversion_AutoIncrement=y only raises Res_Fileversion on every build, Res_ProductVersion then stays behind and
;has to be set by hand.

;===============================================================================================================================
; CITROScreenSaver
;===============================================================================================================================
;Windows screensaver (.scr) of CITRO Computer (in 2026 temporarily named CCScreenSaver and CCCITROScreenSaver), see also
;README.md. It shows a slideshow of slides, each consisting of a background image,
;a picture, a two line headline and a text. All slide data (images, texts, settings) is embedded into the exe, see
;"SLIDE RESOURCES" below.
;
;ORIGIN / AUTHORSHIP
;  - Written by Markus Debus, CITRO Computer, in 2021; revised and extended in 2026 (partly AI assisted), see the
;    changelog below.
;  - No third party code: earlier versions used _ProcessGetParent/_ProcessGetChildren (SmOke_N), ResourcesEx.au3
;    (Zedna/guinness) and IniString.au3 (ResNullius/MrCreatoR) from the AutoIt forum; for the publication under the
;    GPL they were replaced by own code (_ProcessParent, _ProcessChildCount, _ResourceGetBytes, _ResourceGetImage,
;    _IniReadString). Thanks to these authors for the ideas.
;  - Project page: https://github.com/fixsomebits/CITROScreenSaver
;  - License: GPL-3.0-or-later with attribution (section 7(b)), see LICENSE and NOTICE.
;  - Developed with AutoIt 3.3.18 / SciTE4AutoIt3, compiled as 32 bit exe and renamed to .scr after compiling.
;
;COMMAND LINE (the parameters are passed by Windows)
;  (none), /c, /c:hwnd, /c hwnd   settings dialog (with /c modal to the Windows screensaver dialog)
;  /s                             run the screensaver
;  /p hwnd                        preview in the small monitor picture of the Windows screensaver dialog
;
;PROGRAM FLOW (/s)
;  1. read and validate the global settings (settings.ini of the default slide, section [Global], then the user
;     settings of the settings dialog from the registry, which take precedence)
;  2. ScreenSaver(): determine the monitors (_SetupDisplays), cover all monitors with a black window at once and start
;     the input monitoring
;  3. prepare all slides: load background, picture, text and slide settings and render every slide once per monitor
;     resolution (_RenderSlide) into a GDI bitmap
;  4. create one layered window per monitor (two with crossfade) and fade in the first slide(s)
;  5. main loop: show the slides for NextSpeed seconds, choose the next slide(s) (_AssignNextSlides) and change them on
;     all monitors synchronously (_FadeAll); MultiMonitor=3: the slide moves to the next monitor with every change;
;     MultiMonitor=4: the slide moves across the monitors (_MoveLeg) and changes at the turning points
;  6. any keyboard or mouse input closes all windows (_CheckUserInput -> CloseScreenSaver)
;
;COORDINATES
;  - all positions and sizes in settings.ini refer to a 1920x1080 design canvas
;  - for every monitor the canvas is scaled uniformly and centered; the remaining area gets the BorderColor
;    (Stretch=1: the canvas is stretched to the whole monitor instead)
;  - the process is DPI aware, so all window positions and sizes are real screen pixels
;
;LOGGING
;  - switched on/off in settings.ini of the default slide: [Global] Log=1 writes a log file next to the exe (for
;    development and troubleshooting), Log=0 or no Log key = no log file (release version)
;===============================================================================================================================

;Changelog Version 2026:
; - Opt("MustDeclareVars", 1), all variables explicitly declared as Global/Local
; - Au3Check with strict parameters (-d -w 1..7)
; - Text output moved to function _DrawLine() (one graphics context per slide instead of one per line)
; - Fix: GDI/memory leak in UpdateLayeredWindow() (deselect bitmap, ReleaseDC with the correct hWnd)
; - $b_UseLog / $s_LogFile no longer redeclared (declared in logfile.au3), only their values are overridden
; - Code signing (SignFile.exe) temporarily commented out
; - Year in Res_Comment and Res_ProductName updated to 2026, copyright in the info dialog updated to 2021-2026
; - _ProcessGetParent: result of Process32Next is now evaluated (fixes Au3Check warning $a_pnext and
;   a possible endless loop if the PID is not found in the process list)
; - Fade always ends exactly at alpha 0 or 255, regardless of SpeedIn/SpeedOut
; - _DrawLine falls back to Arial if a font is not installed, no more crash if measuring the text fails
; - Preview checks IsArray() before access and ends when the preview window no longer exists
; - OnAutoItExit() registered via OnAutoItExitRegister (cursor + GDI+ shutdown on exit)
; - lines.txt works with CRLF and LF line endings; a single-line lines.txt without line break is no longer skipped
; - Optional crossfade, configurable in settings.ini (SET_0), section [Global]: Crossfade=0|1 (default 0),
;   only takes effect together with Animate=1; the crossfade takes as long as fade out + fade in together
;   (step width calculated from SpeedIn and SpeedOut); z-order of the two windows set explicitly via SetWindowPos
; - UpdateLayeredWindow(): new mode 3 = hide instantly
; - Logging enabled during development ($b_UseLog = True) - replaced later by the setting [Global] Log in settings.ini
; - Command line accepts "/c", "/c:hwnd" and "/c hwnd"; an invalid or missing hWnd shows the settings without parent;
;   invalid parameters are logged using $CmdLineRaw (instead of the array $CmdLine, which appeared empty)
; - Slide settings are read in two stages (slide INI -> SET_0 -> hard coded default), a slide INI only
;   needs to contain the values that differ
; - Any keyboard or mouse input ends the screensaver (GetLastInputInfo, function _CheckUserInput),
;   also during a running transition; the 1 second grace period after start is kept
; - Main loop checks every 100 ms, display time measured with TimerDiff instead of a sleep counter;
;   the log line "$i_sleepcounter" (every second) is removed
; - Preview: check for closed window / other screensaver only once per second
; - All comments and log file texts translated to English
; - Removed the unreachable error message in the preview button handler of the settings dialog
;   (the script already exits at startup if it is not compiled)
; - Checked ResourcesEx.au3 - no double free: images from _Resource_GetAsImage() (RT_RCDATA) are not stored
;   internally, so disposing them in the script is correct and required; explanatory comment added
; - Typo in comment fixed (192x1080 -> 1920x1080)
; - All settings are validated consistently; a missing or invalid value results in the default value,
;   invalid values are logged (functions _ReadIntSetting, _ValidateInt, _ValidateColor)
;   [Global]: NextSpeed 5-60 (default 15), Animate 0|1 (default 0), SpeedIn/SpeedOut 5-30 (default 5),
;   Random 0|1 (default 0), Crossfade 0|1 (default 0)
; - Slide settings validated as well (_ReadSlideInt, _ReadSlideColor, _ReadSlideString),
;   positions/sizes within the 1920x1080 canvas, font size 6-200, font style 0-15, colors 0xAARRGGBB
; - Settings dialog in the language of the Windows user interface: English, German, Spanish, French, Portuguese,
;   Chinese (Simplified) and Russian; unsupported languages use English (table $aLangText, functions _GetLanguageIndex, _Lng)
; - _MsgBox uses MessageBoxW (Unicode) so that non-latin texts are displayed correctly
; - Source file saved as UTF-8 with BOM (required for the non-latin characters in $aLangText)
; - Preview (/p) on Windows 7 and older (build < 9200): layered child windows are not supported there, so the
;   preview uses a normal child window with a picture control instead (no fades, no crossfade) - function _ShowSlideStatic;
;   Windows 8 and newer, and the real screensaver (/s) on all versions, are unchanged
; - Picture is fitted into the frame maxpicturewidth x maxpictureheight with the smaller of the two scale factors,
;   so it always fits completely (before, only the longer side of the picture was considered, which overflowed
;   non-square frames)
; - Random order (Random=1) works like shuffling a deck of cards: every slide is shown exactly once per round,
;   then a new round starts; never the same slide twice in a row, also not at the change of rounds
;   (functions _NextRandomSlide, _ResetShownSlides)
; - Changelog consolidated into one list without version numbers
; - Settings dialog: if the window passed with /c has no parent, it is used directly as parent (before: crash in
;   WinGetPos); the parent is only re-enabled if it was disabled before; the dialog is centered on the parent window
;   (before: its top left corner was placed at the parent center) and kept on the screen; labels no longer wider
;   than the dialog
; - Cleanup of the slide images starts at index 1 (index 0 is never used), handles are reset to 0 after disposing;
;   outdated comment "element 0 holds defaults" corrected
; - Removed the redundant @Compiled checks (singleton check, command line evaluation, version label) - the check at
;   startup is the only one needed, the script exits there if it is not compiled
; - textposy is now the real position of the first text line (line 3 of lines.txt): y = textposy + (line - 3) * textspace
;   (before: textposy + line * textspace, i.e. the first text line was 3 * textspace below textposy);
;   hard coded default changed from 280 to 436 (same position as before).
;   IMPORTANT: settings.ini must be adjusted: new textposy = old textposy + 3 * textspace (e.g. 280 + 3 * 45 = 415)
; - Encoding of lines.txt and settings.ini is detected automatically (function _GetResourceText replaces
;   _Resource_GetAsString): UTF-8 with or without BOM, UTF-16 with BOM, otherwise ANSI; before, UTF-8 files without BOM
;   showed broken umlauts. Recommendation in the header comment: save text files as UTF-8.
; - Text is always drawn with grayscale antialiasing (TextRenderingHintAntiAlias), independent of the Windows font
;   smoothing setting (before: ClearType on most systems, whose colored edges were smeared when scaling the slide)
; - Screensaver mode: the black background window is shown immediately at start, before the slides are prepared
;   (before: the desktop stayed visible without mouse cursor during the preparation); user input is monitored from
;   the start, input while preparing the slides closes the screensaver at once (function _UserInputDetected)
; - DPI awareness (per monitor v2, fallback per monitor / system - function _SetDpiAwareness): Windows reports the real
;   screen resolution and no longer stretches the windows on displays with 125/150/200 % scaling (slides were blurry);
;   removed the "* 2" workaround for the black background window and the scaling heuristic for the preview size
;   (now the client area of the preview window); the settings dialog is scaled with the DPI factor (_GetDpiScale, _DPI)
; - Comment block about the slide resources revised (resource names, own background needs its own Res_File_Add line,
;   how to hide picture or text on a slide, per-key fallback of the slide settings) and separated from the changelog
; - Slides are drawn directly in screen resolution instead of being composed at 1920x1080 and scaled afterwards:
;   text is sharp at every resolution (e.g. 4K), pictures are scaled from the original; the 1920x1080 design canvas is
;   scaled uniformly and centered - screens with another aspect ratio (16:10, 4:3, 21:9) get borders instead of a
;   distorted slide; new setting [Global] BorderColor=0xAARRGGBB (default 0xFF000000 = black, alpha is ignored)
; - Each slide is converted into a GDI bitmap (HBITMAP) only once when preparing the slides ($aSlideHBitmaps, replaces
;   $aImagesresized); before, every fade made a full copy of the slide (33 MB at 4K, 2-3 times per slide change).
;   UpdateLayeredWindow() only selects the prepared bitmap; the Windows 7 preview passes a copy to the picture control
; - Slideshow on all monitors: new setting [Global] MultiMonitor=0|1|2 (0 = primary monitor only, 1 = same slide on all
;   monitors, 2 = different slides on the monitors, default 2); monitors are enumerated at start (_SetupDisplays), the
;   slides are rendered once per distinct resolution (_SetupSizeGroups, _RenderSlide), every monitor has its own slide
;   window(s), all monitors change synchronously (_FadeAll replaces UpdateLayeredWindow); random order with several
;   monitors: no slide on two monitors at once and no monitor shows the same slide twice in a row (if there are enough
;   slides); sequential order: monitor 1 starts with slide 1, monitor 2 with slide 2, ... and each moves on by one slide
; - Comments extended (program overview, origin / authorship of the code, description of all functions and sections)
; - Logging is switched on/off in settings.ini instead of the code: [Global] Log=0|1 (default 0 = off); SET_0 is now read
;   at the very beginning, logging stays off until this setting has been read
; - Single instance check is independent of upper/lower case and extra spaces in the command line ("/s" and "/S" are
;   the same instance); the mutex name gets the prefix $s_guiname & "_" so it cannot collide with other programs
; - #AutoIt3Wrapper_UseX64=n: the exe is always compiled as 32 bit, independent of the AutoIt3Wrapper default setting
; - Removed the unnecessary GetSlideSetting() call at startup: the slide settings are only needed while the slides are
;   prepared, and there GetSlideSetting($counter) is called for every slide before it is rendered
; - _MsgBox checks the result of DllCall: if the call fails, the error is logged and 0 is returned (with @error = 1)
;   instead of ending the program with "Subscript used on non-accessible variable"
; - Cleanup: removed the unused include ScreenCapture.au3 (WinAPIGdi.au3, which is needed for the monitor functions
;   _WinAPI_EnumDisplayMonitors / _WinAPI_GetMonitorInfo, is now included directly) and the unused variable
;   $slideguibkcolor including its GUISetBkColor() call (no effect on layered windows, UpdateLayeredWindow draws the
;   complete window content)
; - Comment at #AutoIt3Wrapper_UseX64=n explains why the screensaver must be compiled as 32 bit
; - Fades are time based instead of step based: before, the duration depended on the real length of Sleep(10) (10 or
;   15.6 ms, depending on other programs) and on the time UpdateLayeredWindow needs per monitor (4K, several monitors),
;   so the same settings gave very different fade times. Now SpeedIn/SpeedOut are converted into a fixed duration
;   (255 / Speed * 16 ms, matches the old speed on a normal PC), the alpha value is calculated from the elapsed time;
;   slower systems draw fewer frames but the fade takes the same time. The crossfade takes fade out + fade in time.
;   New: soft fade curve (smoothstep, see _FadeCurve), each fade logs planned/real duration and the number of frames
; - Preview (/p): tested real child windows (WS_CHILD + WS_EX_LAYERED, with Windows 8 compatibility in the manifest)
;   instead of popup windows attached with SetParent - the Windows screensaver dialog became very slow (every click and
;   every change in the dropdown list had a delay), so this was reverted; the comment at the preview windows in
;   ScreenSaver() explains why WS_POPUP + SetParent is used on purpose
; - New settings dialog: the buttons "Preview" (Windows shows a preview in its screensaver dialog) and "About" were
;   removed, the copyright is shown in the dialog (click = new e-mail). The user can change NextSpeed, Random, Animate,
;   Crossfade, SpeedIn, SpeedOut (sliders, the fade duration is shown in ms), MultiMonitor (drop down list) and
;   BorderColor (Windows color picker). Buttons: "Defaults" (values of settings.ini), "OK" (save), "Cancel".
;   The values are stored per Windows user in the registry (HKCU\Software\CITRO Computer\<$s_guiname>) and take
;   precedence over [Global] in settings.ini (_ReadGlobalSetting); only values that differ from settings.ini are stored
;   (_SaveUserSettings), so a later change of settings.ini still takes effect for all other values. Log stays a
;   settings.ini-only setting. All texts in 7 languages; the title label is high enough for the 18 pt font (D.4)
; - Settings dialog: SpeedIn/SpeedOut sliders from "slow" (left) to "fast" (right) without a number (the fade duration in ms
;   was confusing and became smaller from left to right); tooltips for every setting in all 7 languages (_SetTip)
; - Wider range of the fade duration: SpeedIn/SpeedOut 5..30 now give 2 to 0.5 seconds (linear, 60 ms per step, constants
;   $FADE_MS_SLOW / $FADE_MS_FAST in _FadeMs) instead of about 0.8 to 0.14 seconds; the crossfade takes 1 to 4 seconds;
;   comments and tooltips adapted
; - Settings dialog: the SpeedIn/SpeedOut sliders show the resulting fade duration in seconds next to their title
;   (like the display time), with the decimal separator of the dialog language (_FadeSecText)
; - Settings dialog: the MultiMonitor drop down list got an additional (duplicate) entry every time the values were shown
;   (at the start and with "Defaults"), because GUICtrlSetData adds an entry instead of selecting it, and no entry was
;   selected - now the list is rebuilt and the entry is selected explicitly; more log output for MultiMonitor
; - MultiMonitor=1 (same slide on all monitors) only showed the slide on the primary monitor: monitors with the same
;   resolution share one slide bitmap, but a bitmap can only be selected into one device context at a time - _FadeAll
;   created one memory DC per display, SelectObject failed for the other displays and their windows stayed black.
;   Now displays with the same bitmap share one memory DC (also fixes the rare case of the same random slide on two
;   monitors with MultiMonitor=2)
; - New MultiMonitor mode 3 "one monitor at a time": only one monitor shows a slide, with every change the slide moves to
;   the next monitor from left to right (_WanderOrder), starting on the primary monitor; with crossfade the old slide
;   fades out while the new one fades in on the next monitor (_FadeAll with $iOnly/$iInverse), without crossfade first
;   fade out, then fade in, without animation instantly. With one monitor it works like mode 0. New entry in the drop
;   down list of the settings dialog, tooltip extended (7 languages)
; - Release: code signing (SignFile.exe) enabled again; logging is switched off in settings.ini (Log=0)
; - New setting [Global] Stretch=0|1 (also in the settings dialog, checkbox in "Displays"): 1 = on screens that are not
;   16:9 the slide is stretched to the whole screen instead of getting borders; texts and pictures are stretched with a
;   world transform (_GDIPlus_GraphicsScaleTransform), so they are still drawn sharp in the target resolution. The
;   border color is disabled in the dialog while Stretch is checked. Tooltips in 7 languages
; - PROTOTYPE MultiMonitor=4 "slide moves across the monitors": one slide window moves slowly from the leftmost to the
;   rightmost monitor and back (_MoveLeg: time based, soft curve, frames synchronized with DwmFlush, $MOVE_MS_PER_LEG =
;   30 s per way), the next slide is faded in at each turning point; no mouse move event on the moving window (Windows
;   sends mouse moves when a window moves under the cursor). New entry in the drop down list (test)
; - Moving slide (prototype): constant speed instead of the soft curve (it was slow and juddering near the turning points);
;   the window moves by the same whole number of pixels in every frame, calculated from the refresh rate
; - MultiMonitor=4 "slide moves across the monitors" finished: exactly 1 pixel per screen refresh (the fixed duration
;   $MOVE_MS_PER_LEG was removed - 3840 px at 60 Hz = 64 s per way), crossfade at the turning points (the top window is
;   placed there right before the crossfade), "(test)" removed from the drop down list; the display time (NextSpeed) is
;   disabled in the settings dialog in this mode; tooltips for MultiMonitor and NextSpeed extended (7 languages)
; - Moving slide: 2 pixels per screen refresh instead of 1 (too slow) - constant $MOVE_PX_PER_FRAME, 32 s per way at 60 Hz
; - Settings dialog: labels of unavailable settings are no longer disabled but only shown in gray (_SetLabelActive), so
;   their tooltips still explain why the setting is not available (Windows shows no tooltips for disabled controls);
;   with MultiMonitor=4 the display time shows "-" instead of a value
; - Project renamed from "CITRO ScreenSaver" (CITROScreenSaver.au3/.exe/.scr/.ico) to "CCScreenSaver" (CCScreenSaver.au3,
;   CCScreenSaver.exe/.scr, icon CCScreenSaver.ico, window title, settings dialog); the registry key of the user settings
;   is now HKCU\Software\CITRO Computer\CCScreenSaver (settings saved under the old name are not taken over);
;   new file readme.txt with the documentation of the project
; - Settings dialog: the crossfade checkbox has no text anymore, its text is a separate label next to it - so the tooltip
;   is also shown while the checkbox is disabled (Animate off); a click on the label toggles the checkbox
; - Moving slide: the speed is now given in pixels per second ($MOVE_PX_PER_SEC = 120, replaces $MOVE_PX_PER_FRAME) and
;   is the same on every computer, independent of the refresh rate (60 Hz = 2 px per frame as before, 144 Hz = about
;   0.83 px per frame); the position is calculated from the time taken right after DwmFlush
; - Moving slide on monitors with different resolutions / positions: the slide moves inside the band that ALL monitors
;   cover (window reduced to the band height if needed, centered in it), so it is never cut off; the slides are
;   rendered in the size of the moving window. Layouts that do not fit (monitors not side by side, too little common
;   height, very different resolutions) automatically use MultiMonitor=3 instead (_MoveLayoutProblem, logged);
;   tooltip extended (7 languages)
; - Language table: the tooltip rows (tip_*) are split into one line per language - the MultiMonitor tooltip made a source
;   line longer than 4095 characters, which AutoIt does not accept ("records longer than 4100 characters")
; - Moving slide: comment explains that the vertical position of the common band follows the monitor arrangement in the
;   Windows display settings (align the monitor centers there to move the slide through the middle); readme extended
; - Slides are found automatically: the Res_File_Add lines contain fixed slots for data\slide1 .. data\slide20
;   (background.jpg, picture.jpg, lines.txt, settings.ini - missing files are skipped), _DetectSlides() finds out at
;   startup which folders were embedded (a slide needs at least a background, a picture or a text; gaps are allowed) and
;   maps the slide index to the folder number ($g_aSlideId). $numberofslides = 8 is no longer set in the code; an own
;   background no longer needs an own Res_File_Add line
; - Default background renamed from data\default\background-cc.jpg to data\default\background.jpg (same name as in
;   the slide folders)
; - Preparation for the publication on GitHub (https://github.com/citrocom/CCScreenSaver):
;   - License GPL-3.0-or-later with an attribution term (section 7(b)): SPDX header, files LICENSE and NOTICE
;   - third party code from the AutoIt forum without a license replaced by own code: _ProcessParent /
;     _ProcessChildCount (process list, 64 bit safe structure), _ResourceGetBytes / _ResourceGetImage (embedded
;     resources, replaces ResourcesEx.au3), _IniReadString (replaces IniString.au3)
;   - LogFile.au3 is included from the subfolder includes\ of the project (published with it)
;   - personal data removed: path of the signing tool (the Run_After line is now an optional, commented example);
;     the settings dialog shows the project page instead of the e-mail address (a click opens it)
;   - readme.txt replaced by README.md; sample slides (retro computers, own drawings) and an own icon for the repository
; - Name written as "CCScreenSaver" (like the repository https://github.com/citrocom/CCScreenSaver): script, exe/scr, icon,
;   window title, project URL; the registry key only changes its spelling (Windows ignores the case, saved user settings
;   are kept)
; - Logging integrated into the script (Logfile(), _Log_Flush(), buffered writing) - includes\LogFile.au3 is no longer
;   needed; only the functions used here are kept (no log levels, no mail buffer, no other log files)
; - Version directives: Res_ProductVersion (= Res_Fileversion), Res_Description, Res_CompanyName and
;   Res_LegalCopyright completed
; - Display name in the Windows screensaver dialog independent of the file name: data\default\name.ini is embedded as
;   string table (RT_STRING, string 1 = IDS_DESCRIPTION, e.g. "CITROScreenSaver"); the settings dialog shows the same
;   name (_GetDisplayName). Registry key, mutex and window titles keep the internal name $s_guiname
; - Res_Comment contains the project page https://github.com/citrocom/CCScreenSaver (shown in the file properties)
; - Project renamed to "CCCITROScreenSaver" (repository https://github.com/citrocom/CCCITROScreenSaver): script, exe/scr,
;   icon, window title, project URL; the registry key is now HKCU\Software\CITRO Computer\CCCITROScreenSaver - user
;   settings of the key CCScreenSaver are moved there once (_MigrateRegKey)
; - Res_Comment removed again (Windows Explorer does not show "Comments" of .exe files)
; - Project renamed to "CITROScreenSaver" (repository https://github.com/fixsomebits/CITROScreenSaver): script, exe/scr, icon,
;   window title, project URL; the registry key is now HKCU\Software\CITRO Computer\CITROScreenSaver - user settings of the
;   keys CCCITROScreenSaver and CCScreenSaver are moved there once (_MigrateRegKey)

;===============================================================================================================================
; SLIDE RESOURCES (not part of the changelog)
;===============================================================================================================================
;All slide data is embedded into the exe with the #AutoIt3Wrapper_Res_File_Add lines at the top. They contain fixed
;slots for data\slide1 .. data\slide20 ($MAX_SLIDES); only files that exist are embedded - missing files are skipped by
;AutoIt3Wrapper ("Skipping #AutoIt3Wrapper_Res_File_Add ..."). So a new slide only needs a new folder - no code change.
;Which slides are shown is found out at startup (_DetectSlides): a folder slideN is a slide if it contains at least
;one of background.jpg, picture.jpg or lines.txt (a folder with only a settings.ini would just show the default
;content and is ignored). Gaps are allowed (e.g. slide1, slide2, slide5 = 3 slides); $g_aSlideId maps the slide index
;1..$numberofslides to the folder number. Without any slide folder the default slide is shown.
;All parts that a slide does not contain are taken from the default slide.
;
;resource names (n = folder number 1..20, 0 = default):
;  JPG_n-BG  background image  (default JPG_0-BG = data\default\background.jpg)
;  JPG_n     picture           (default JPG_0)
;  TXT_n     lines.txt         (default TXT_0)
;  SET_n     settings.ini      (default SET_0)
;
;background (JPG_n-BG):
;  - the default background JPG_0-BG MUST exist - without it the screensaver exits
;  - a slide without own background uses JPG_0-BG
;  - the slide is designed on a 1920x1080 canvas, so backgrounds should be 1920x1080 as well
;  - an own background for a slide: data\slideN\background.jpg (the line for it already exists at the top)
;
;picture (JPG_n):
;  - a slide without own picture uses the default picture JPG_0; if JPG_0 does not exist either, no picture is drawn
;  - the picture is fitted into the frame maxpicturewidth x maxpictureheight around picturecenterx/y (settings.ini),
;    keeping its aspect ratio (small pictures are enlarged to the frame)
;  - to show NO picture on a slide although JPG_0 exists: set maxpicturewidth=1 and maxpictureheight=1 in the
;    settings.ini of that slide
;
;text (TXT_n = lines.txt):
;  - line 1 and 2 = headline, line 3 and following = text (line 3 is drawn at textposy, every further line textspace below)
;  - a slide without own lines.txt, or with an EMPTY lines.txt (0 bytes), uses the default text TXT_0
;  - to show NO text on a slide: use a lines.txt that only contains empty lines (at least one line break)
;  - encoding: preferably UTF-8 (with or without BOM) - works on every Windows system. UTF-16 with BOM works as well.
;    ANSI also works, but umlauts etc. are only displayed correctly on systems with a matching code page
;    (e.g. Western European Windows-1252). See _GetResourceText().
;
;settings (SET_n = settings.ini):
;  - section [Global] (NextSpeed, Animate, SpeedIn, SpeedOut, Random, Crossfade, BorderColor, MultiMonitor, Stretch, Log) is only
;    read from SET_0
;  - section [Slide] is read per key: slide settings.ini -> SET_0 -> hard coded default. So a slide settings.ini only
;    needs to contain the values that differ from SET_0; missing or invalid values fall back to the next stage
;    (invalid values are logged). Value ranges: see GetSlideSetting() and the global settings
;===============================================================================================================================

#include <Misc.au3>
#include <GUIConstants.au3>
#include <GDIPlus.au3>
#include <WinAPI.au3>
#include <WinAPIGdi.au3>
#include <WinAPIHObj.au3>

Opt("MustDeclareVars", 1)

#cs
	preview on Windows 7 and older: no layered child windows there - handled via $b_PreviewNoLayered
#ce

;===============================================================================================================================
; INITIALIZATION
;===============================================================================================================================
;internal name of the screensaver - used for window titles, the mutex and the registry key (do not change, otherwise
;saved user settings are no longer found)
Global Const $s_guiname = "CITROScreenSaver"
;display name - shown in the settings dialog. It is the string IDS_DESCRIPTION (1) from data\default\name.ini, the same
;name the Windows screensaver dialog shows; without name.ini (or when not compiled) $s_guiname is used
Global $s_DisplayName = _GetDisplayName($s_guiname)
;project page (shown in the settings dialog, a click opens it)
Global Const $PROJECT_URL = "https://github.com/fixsomebits/CITROScreenSaver"

;log file (see LOGGING at the end of the script)
;Logging is switched on/off in settings.ini of the default slide (SET_0): [Global] Log=0|1 (default 0 = off).
;Until that setting has been read, logging stays off - otherwise reading the settings could already create a log file.
Global $b_UseLog = False
Global Const $LOG_BUFFER_LINES = 100
Global Const $LOG_FLUSH_MS = 1000
Global $g_sLogBuffer = ""
Global $g_iLogBufferCount = 0
Global $g_bLogInit = False
Global $g_bLogFlushing = False
Global $s_LogFile = @ScriptDir & "\" & StringLeft(@ScriptName, StringLen(@ScriptName) - 4) & @HOUR & @MIN & @SEC & @MSEC & ".log"
;settings.ini of the default slide (SET_0): contains the global settings and the defaults of all slides.
;Read as early as possible, because it also decides whether logging is switched on.
Global $DefaultSettings = _GetResourceText("SET_0")
$b_UseLog = (_ReadIntSetting($DefaultSettings, "Global", "Log", 0, 0, 1) = 1)
LogFile("Logging switched on in settings.ini ([Global] Log=1), log file: " & $s_LogFile)

;DPI awareness - must be set before any window is created.
;Without it, Windows reports a virtual (scaled down) resolution on displays with 125/150/200 % scaling and stretches
;the windows afterwards, which makes the slides blurry. With it, all sizes and positions are real screen pixels.
_SetDpiAwareness()
Global $g_fDpiScale = _GetDpiScale() ;e.g. 1.5 at 150 % scaling - used to scale the settings dialog, see _DPI()

;the only @Compiled check: everything after this point only runs in the compiled script
If Not @Compiled Then
	Logfile("Error: This script only works when compiled")
	MsgBox(0, "Error", "This script only works when compiled")
	Exit
EndIf

;only one instance per command line: Windows may start the screensaver again while it is still running, and the
;settings dialog should not open twice
LogFile("$CmdLineRaw: " & $CmdLineRaw)
;the mutex name is built from the normalized command line: lower case (Windows may pass "/s" or "/S"), runs of spaces
;reduced to one, leading/trailing spaces removed; "\" is not allowed in mutex names (except "Global\"/"Local\") and is
;replaced; the prefix ($s_guiname & "_") keeps the name unique and non-empty when there are no parameters
Global $s_SingletonName = StringReplace($s_guiname & "_" & StringLower(StringStripWS($CmdLineRaw, 7)), "\", "_")
LogFile("Singleton mutex name: " & $s_SingletonName)
If _Singleton($s_SingletonName, 1) = 0 Then
	Logfile("Error: an instance of " & $s_guiname & " with the parameters " & $CmdLineRaw & " is already running, so it cannot be started a second time.")
	;MsgBox(0, "$CmdLineRaw", $CmdLineRaw)
	Exit
EndIf

;===============================================================================================================================
; CONFIGURATION
;===============================================================================================================================
;all slides are designed on a 1920x1080 canvas (16:9): all positions and sizes in settings.ini refer to it
Global Const $DESIGN_WIDTH = 1920, $DESIGN_HEIGHT = 1080
;slides: up to $MAX_SLIDES folders data\slide1 .. data\slide20 (fixed slots in the Res_File_Add lines at the top);
;_DetectSlides() finds out at startup which of them exist in the exe and fills $g_aSlideId (slide index -> folder
;number, 0 = default slide); $numberofslides = number of slides that are shown, see SLIDE RESOURCES
Global Const $MAX_SLIDES = 20
Global $g_aSlideId[$MAX_SLIDES + 1]
Global $numberofslides = _DetectSlides()

;user interface language of the settings dialog
;columns: 0 = key, 1 = English (fallback), 2 = German, 3 = Spanish, 4 = French, 5 = Portuguese, 6 = Chinese (Simplified), 7 = Russian
;%s in a text is replaced by the name of the screensaver, \n by a line break (tooltips)
;tooltips (tip_*): one language per line - AutoIt does not accept source lines longer than 4095 characters
Global Const $aLangText[37][8] = [ _
		["version", "Version:", "Version:", "Versión:", "Version :", "Versão:", "版本：", "Версия:"], _
		["grp_slides", "Slides", "Folien", "Diapositivas", "Diapositives", "Slides", "幻灯片", "Слайды"], _
		["nextspeed", "Display time per slide", "Anzeigedauer je Folie", "Tiempo de visualización por diapositiva", "Durée d'affichage par diapositive", "Tempo de exibição por slide", "每张幻灯片的显示时间", "Время показа слайда"], _
		["sec", "s", "s", "s", "s", "s", "秒", "с"], _
		["decsep", ".", ",", ",", ",", ",", ".", ","], _
		["random", "Random order", "Zufällige Reihenfolge", "Orden aleatorio", "Ordre aléatoire", "Ordem aleatória", "随机顺序", "Случайный порядок"], _
		["grp_transition", "Transition", "Übergang", "Transición", "Transition", "Transição", "过渡效果", "Переход"], _
		["animate", "Fade slides in and out", "Folien ein- und ausblenden", "Fundido de entrada y salida", "Fondu à l'apparition et à la disparition", "Esmaecer os slides", "淡入淡出幻灯片", "Плавное появление и исчезновение"], _
		["crossfade", "Crossfade directly to the next slide", "Direkt zur nächsten Folie überblenden", "Fundido cruzado a la siguiente diapositiva", "Fondu enchaîné vers la diapositive suivante", "Transição cruzada para o próximo slide", "直接交叉淡入到下一张幻灯片", "Перекрёстный переход к следующему слайду"], _
		["speedin", "Fade-in speed", "Einblendgeschwindigkeit", "Velocidad de aparición", "Vitesse d'apparition", "Velocidade de entrada", "淡入速度", "Скорость появления"], _
		["speedout", "Fade-out speed", "Ausblendgeschwindigkeit", "Velocidad de desaparición", "Vitesse de disparition", "Velocidade de saída", "淡出速度", "Скорость исчезновения"], _
		["grp_display", "Displays", "Bildschirme", "Pantallas", "Écrans", "Telas", "显示器", "Мониторы"], _
		["multimon", "Multiple monitors", "Mehrere Monitore", "Varios monitores", "Plusieurs écrans", "Vários monitores", "多显示器", "Несколько мониторов"], _
		["mm0", "Primary monitor only", "Nur auf dem Hauptmonitor", "Solo en el monitor principal", "Écran principal uniquement", "Somente no monitor principal", "仅主显示器", "Только основной монитор"], _
		["mm1", "Same slide on all monitors", "Gleiche Folie auf allen Monitoren", "La misma diapositiva en todos los monitores", "Même diapositive sur tous les écrans", "Mesmo slide em todos os monitores", "所有显示器显示相同的幻灯片", "Один и тот же слайд на всех мониторах"], _
		["mm2", "Different slides on the monitors", "Verschiedene Folien auf den Monitoren", "Diapositivas distintas en los monitores", "Diapositives différentes sur les écrans", "Slides diferentes nos monitores", "各显示器显示不同的幻灯片", "Разные слайды на мониторах"], _
		["mm3", "One monitor at a time, changing with every slide", "Jeweils ein Monitor, wechselt mit jeder Folie", "Un monitor cada vez, cambia con cada diapositiva", "Un seul écran à la fois, change à chaque diapositive", "Um monitor por vez, muda a cada slide", "每次一个显示器，随每张幻灯片切换", "По одному монитору, меняется с каждым слайдом"], _
		["mm4", "Slide moves across the monitors", "Folie wandert über die Monitore", "La diapositiva se desplaza por los monitores", "La diapositive se déplace sur les écrans", "O slide se move pelos monitores", "幻灯片在显示器间移动", "Слайд перемещается по мониторам"], _
		["stretch", "Stretch slides on screens that are not 16:9", "Folien auf Bildschirmen strecken, die nicht 16:9 sind", "Estirar las diapositivas en pantallas que no son 16:9", "Étirer les diapositives sur les écrans autres que 16:9", "Esticar os slides em telas que não são 16:9", "在非 16:9 屏幕上拉伸幻灯片", "Растягивать слайды на экранах не 16:9"], _
		["bordercolor", "Border color (screens that are not 16:9)", "Randfarbe (Bildschirme, die nicht 16:9 sind)", "Color del borde (pantallas que no son 16:9)", "Couleur de bordure (écrans autres que 16:9)", "Cor da borda (telas que não são 16:9)", "边框颜色（非 16:9 屏幕）", "Цвет рамки (экраны не 16:9)"], _
		["choose", "Choose...", "Auswählen...", "Elegir...", "Choisir...", "Escolher...", "选择...", "Выбрать..."], _
		["defaults", "Defaults", "Standard", "Predeterminado", "Par défaut", "Padrão", "默认值", "По умолчанию"], _
		["ok", "OK", "OK", "Aceptar", "OK", "OK", "确定", "ОК"], _
		["slow", "slow", "langsam", "lento", "lent", "lento", "慢", "медленно"], _
		["fast", "fast", "schnell", "rápido", "rapide", "rápido", "快", "быстро"], _
		["tip_nextspeed", _
			"How long each slide is shown before\nthe next slide appears (5 to 60 seconds).\nNot used when the slide moves across the monitors - the slide changes at every turning point.", _
			"Wie lange jede Folie angezeigt wird, bevor\ndie nächste Folie erscheint (5 bis 60 Sekunden).\nNicht verwendet, wenn die Folie über die Monitore wandert - die Folie wechselt an jedem Umkehrpunkt.", _
			"Cuánto tiempo se muestra cada diapositiva antes\nde que aparezca la siguiente (de 5 a 60 segundos).\nNo se usa si la diapositiva se desplaza por los monitores - cambia en cada punto de retorno.", _
			"Durée d'affichage de chaque diapositive avant\nl'apparition de la suivante (de 5 à 60 secondes).\nNon utilisé si la diapositive se déplace sur les écrans - elle change à chaque demi-tour.", _
			"Por quanto tempo cada slide é exibido antes\nde aparecer o próximo (de 5 a 60 segundos).\nNão é usado quando o slide se move pelos monitores - ele muda em cada ponto de retorno.", _
			"每张幻灯片在显示下一张之前的显示时间\n（5 到 60 秒）。\n幻灯片在显示器间移动时不使用 - 幻灯片在每个折返点切换。", _
			"Сколько времени показывается каждый слайд\nдо появления следующего (от 5 до 60 секунд).\nНе используется, если слайд перемещается по мониторам - слайд меняется в каждой точке разворота."], _
		["tip_random", _
			"On: the slides are shown in random order -\nevery slide once per round, never the same slide twice in a row.\nOff: the slides are shown in their order 1, 2, 3, ...", _
			"Ein: Die Folien erscheinen in zufälliger Reihenfolge -\njede Folie einmal pro Durchgang, nie dieselbe Folie zweimal hintereinander.\nAus: Die Folien erscheinen der Reihe nach 1, 2, 3, ...", _
			"Activado: las diapositivas se muestran en orden aleatorio -\ncada una una vez por ronda, nunca la misma dos veces seguidas.\nDesactivado: las diapositivas se muestran en orden 1, 2, 3, ...", _
			"Activé : les diapositives s'affichent dans un ordre aléatoire -\nchacune une fois par tour, jamais la même deux fois de suite.\nDésactivé : les diapositives s'affichent dans l'ordre 1, 2, 3, ...", _
			"Ativado: os slides são exibidos em ordem aleatória -\ncada um uma vez por rodada, nunca o mesmo duas vezes seguidas.\nDesativado: os slides são exibidos na ordem 1, 2, 3, ...", _
			"开启：幻灯片按随机顺序显示 -\n每轮每张显示一次，同一张不会连续出现两次。\n关闭：幻灯片按 1、2、3 ... 的顺序显示。", _
			"Вкл.: слайды показываются в случайном порядке -\nкаждый один раз за круг, один и тот же слайд никогда не идёт дважды подряд.\nВыкл.: слайды показываются по порядку 1, 2, 3, ..."], _
		["tip_animate", _
			"On: the slides fade in and out softly.\nOff: the slides change instantly.", _
			"Ein: Die Folien werden weich ein- und ausgeblendet.\nAus: Die Folien wechseln sofort.", _
			"Activado: las diapositivas aparecen y desaparecen suavemente.\nDesactivado: las diapositivas cambian al instante.", _
			"Activé : les diapositives apparaissent et disparaissent en fondu.\nDésactivé : les diapositives changent instantanément.", _
			"Ativado: os slides aparecem e desaparecem suavemente.\nDesativado: os slides mudam instantaneamente.", _
			"开启：幻灯片平滑地淡入淡出。\n关闭：幻灯片立即切换。", _
			"Вкл.: слайды плавно появляются и исчезают.\nВыкл.: слайды сменяются мгновенно."], _
		["tip_crossfade", _
			"On: the new slide fades in directly over the old one.\nOff: the old slide first fades out to black, then the new one fades in.\nOnly available when fading is switched on.", _
			"Ein: Die neue Folie wird direkt über die alte geblendet.\nAus: Die alte Folie wird erst nach Schwarz ausgeblendet, dann die neue eingeblendet.\nNur verfügbar, wenn das Ein- und Ausblenden eingeschaltet ist.", _
			"Activado: la nueva diapositiva aparece directamente sobre la anterior.\nDesactivado: la anterior se funde primero a negro y luego aparece la nueva.\nSolo disponible si el fundido está activado.", _
			"Activé : la nouvelle diapositive apparaît directement par-dessus l'ancienne.\nDésactivé : l'ancienne s'efface d'abord vers le noir, puis la nouvelle apparaît.\nDisponible uniquement si le fondu est activé.", _
			"Ativado: o novo slide aparece diretamente sobre o anterior.\nDesativado: o anterior escurece primeiro e depois o novo aparece.\nDisponível somente com o esmaecimento ativado.", _
			"开启：新幻灯片直接在旧幻灯片上淡入。\n关闭：旧幻灯片先淡出为黑色，然后新幻灯片淡入。\n仅在启用淡入淡出时可用。", _
			"Вкл.: новый слайд плавно проявляется прямо поверх старого.\nВыкл.: старый слайд сначала затемняется до чёрного, затем появляется новый.\nДоступно только при включённом плавном переходе."], _
		["tip_speedin", _
			"How fast a new slide fades in:\nleft = slow (2 seconds), right = fast (0.5 seconds).\nWith crossfade, the crossfade takes as long as fade-out and fade-in together.", _
			"Wie schnell eine neue Folie eingeblendet wird:\nlinks = langsam (2 Sekunden), rechts = schnell (0,5 Sekunden).\nBeim Überblenden dauert der Übergang so lange wie Aus- und Einblenden zusammen.", _
			"Rapidez con la que aparece una nueva diapositiva:\nizquierda = lento (2 segundos), derecha = rápido (0,5 segundos).\nCon fundido cruzado, la transición dura lo mismo que la desaparición y la aparición juntas.", _
			"Vitesse d'apparition d'une nouvelle diapositive :\nà gauche = lent (2 secondes), à droite = rapide (0,5 seconde).\nAvec le fondu enchaîné, la transition dure autant que la disparition et l'apparition réunies.", _
			"Velocidade com que um novo slide aparece:\nesquerda = lento (2 segundos), direita = rápido (0,5 segundo).\nCom a transição cruzada, ela dura o mesmo que a saída e a entrada juntas.", _
			"新幻灯片淡入的速度：\n左 = 慢（2 秒），右 = 快（0.5 秒）。\n交叉淡入时，过渡时间等于淡出与淡入时间之和。", _
			"Скорость появления нового слайда:\nслева = медленно (2 секунды), справа = быстро (0,5 секунды).\nПри перекрёстном переходе он длится столько же, сколько исчезновение и появление вместе."], _
		["tip_speedout", _
			"How fast the old slide fades out to black:\nleft = slow (2 seconds), right = fast (0.5 seconds).\nWith crossfade, the crossfade takes as long as fade-out and fade-in together.", _
			"Wie schnell die alte Folie nach Schwarz ausgeblendet wird:\nlinks = langsam (2 Sekunden), rechts = schnell (0,5 Sekunden).\nBeim Überblenden dauert der Übergang so lange wie Aus- und Einblenden zusammen.", _
			"Rapidez con la que la diapositiva anterior se funde a negro:\nizquierda = lento (2 segundos), derecha = rápido (0,5 segundos).\nCon fundido cruzado, la transición dura lo mismo que la desaparición y la aparición juntas.", _
			"Vitesse à laquelle l'ancienne diapositive s'efface vers le noir :\nà gauche = lent (2 secondes), à droite = rapide (0,5 seconde).\nAvec le fondu enchaîné, la transition dure autant que la disparition et l'apparition réunies.", _
			"Velocidade com que o slide anterior escurece:\nesquerda = lento (2 segundos), direita = rápido (0,5 segundo).\nCom a transição cruzada, ela dura o mesmo que a saída e a entrada juntas.", _
			"旧幻灯片淡出为黑色的速度：\n左 = 慢（2 秒），右 = 快（0.5 秒）。\n交叉淡入时，过渡时间等于淡出与淡入时间之和。", _
			"Скорость затемнения старого слайда до чёрного:\nслева = медленно (2 секунды), справа = быстро (0,5 секунды).\nПри перекрёстном переходе он длится столько же, сколько исчезновение и появление вместе."], _
		["tip_multimon", _
			"What is shown when several monitors are connected.\nPrimary monitor only / same slide / different slides: all monitors change at the same time.\nOne monitor at a time: with every change the slide moves to the next monitor (from left to right);\nwith crossfade the old slide fades out while the new one fades in on the next monitor.\nSlide moves across the monitors: the slide moves slowly from the left to the right monitor and back,\nthe next slide appears at every turning point (the display time is not used).\nIf the monitors are not side by side or their resolutions differ a lot, 'one monitor at a time' is used instead.", _
			"Was angezeigt wird, wenn mehrere Monitore angeschlossen sind.\nNur Hauptmonitor / gleiche Folie / verschiedene Folien: alle Monitore wechseln gleichzeitig.\nJeweils ein Monitor: Bei jedem Wechsel wandert die Folie zum nächsten Monitor (von links nach rechts);\nbeim Überblenden wird die alte Folie ausgeblendet, während die neue auf dem nächsten Monitor eingeblendet wird.\nFolie wandert über die Monitore: Die Folie bewegt sich langsam vom linken zum rechten Monitor und zurück,\nan jedem Umkehrpunkt erscheint die nächste Folie (die Anzeigedauer wird nicht verwendet).\nStehen die Monitore nicht nebeneinander oder sind ihre Auflösungen sehr unterschiedlich, wird stattdessen 'Jeweils ein Monitor' verwendet.", _
			"Qué se muestra cuando hay varios monitores conectados.\nSolo principal / misma diapositiva / diapositivas distintas: todos los monitores cambian a la vez.\nUn monitor cada vez: en cada cambio la diapositiva pasa al siguiente monitor (de izquierda a derecha);\ncon fundido cruzado, la anterior desaparece mientras la nueva aparece en el siguiente monitor.\nLa diapositiva se desplaza: se mueve lentamente del monitor izquierdo al derecho y vuelve,\nen cada punto de retorno aparece la siguiente (el tiempo de visualización no se usa).\nSi los monitores no están uno al lado del otro o sus resoluciones son muy distintas, se usa 'Un monitor cada vez'.", _
			"Ce qui s'affiche lorsque plusieurs écrans sont connectés.\nÉcran principal / même diapositive / diapositives différentes : tous les écrans changent en même temps.\nUn seul écran à la fois : à chaque changement, la diapositive passe à l'écran suivant (de gauche à droite) ;\navec le fondu enchaîné, l'ancienne disparaît pendant que la nouvelle apparaît sur l'écran suivant.\nLa diapositive se déplace : elle va lentement de l'écran de gauche à celui de droite et revient,\nla suivante apparaît à chaque demi-tour (la durée d'affichage n'est pas utilisée).\nSi les écrans ne sont pas côte à côte ou si leurs résolutions sont très différentes, 'Un seul écran à la fois' est utilisé.", _
			"O que é exibido quando há vários monitores conectados.\nSomente principal / mesmo slide / slides diferentes: todos os monitores mudam ao mesmo tempo.\nUm monitor por vez: a cada troca o slide passa para o próximo monitor (da esquerda para a direita);\ncom a transição cruzada, o anterior desaparece enquanto o novo aparece no próximo monitor.\nO slide se move: ele vai lentamente do monitor esquerdo ao direito e volta,\no próximo aparece em cada ponto de retorno (o tempo de exibição não é usado).\nSe os monitores não estiverem lado a lado ou suas resoluções forem muito diferentes, 'Um monitor por vez' é usado.", _
			"连接多个显示器时显示的内容。\n仅主显示器 / 相同幻灯片 / 不同幻灯片：所有显示器同时切换。\n每次一个显示器：每次切换时幻灯片移到下一个显示器（从左到右）；\n交叉淡入时，旧幻灯片淡出的同时新幻灯片在下一个显示器上淡入。\n幻灯片在显示器间移动：幻灯片从左侧显示器缓慢移到右侧并返回，\n每个折返点显示下一张幻灯片（不使用显示时间）。\n如果显示器不是并排放置或分辨率差异很大，则改用“每次一个显示器”。", _
			"Что показывается, если подключено несколько мониторов.\nТолько основной / один слайд / разные слайды: все мониторы меняются одновременно.\nПо одному монитору: при каждой смене слайд переходит на следующий монитор (слева направо);\nпри перекрёстном переходе старый слайд исчезает, пока новый появляется на следующем мониторе.\nСлайд перемещается: он медленно движется с левого монитора на правый и обратно,\nв каждой точке разворота появляется следующий слайд (время показа не используется).\nЕсли мониторы стоят не рядом или их разрешения сильно различаются, используется режим «По одному монитору»."], _
		["tip_bordercolor", _
			"Color of the borders on screens that do not have the 16:9 format\nof the slides (e.g. 16:10, 4:3, 21:9).\nOnly used when the slides are not stretched.", _
			"Farbe der Ränder auf Bildschirmen, die nicht das 16:9-Format\nder Folien haben (z. B. 16:10, 4:3, 21:9).\nWird nur verwendet, wenn die Folien nicht gestreckt werden.", _
			"Color de los bordes en pantallas que no tienen el formato 16:9\nde las diapositivas (p. ej. 16:10, 4:3, 21:9).\nSolo se usa si las diapositivas no se estiran.", _
			"Couleur des bordures sur les écrans qui n'ont pas le format 16:9\ndes diapositives (p. ex. 16:10, 4:3, 21:9).\nUtilisée uniquement si les diapositives ne sont pas étirées.", _
			"Cor das bordas em telas que não têm o formato 16:9\ndos slides (por exemplo 16:10, 4:3, 21:9).\nUsada somente quando os slides não são esticados.", _
			"屏幕不是幻灯片的 16:9 比例时（例如 16:10、4:3、21:9）\n边框的颜色。\n仅在不拉伸幻灯片时使用。", _
			"Цвет рамки на экранах, формат которых отличается от 16:9\n(например, 16:10, 4:3, 21:9).\nИспользуется только если слайды не растягиваются."], _
		["tip_stretch", _
			"For screens that do not have the 16:9 format of the slides (e.g. 16:10, 4:3, 21:9).\nOn: the slide is stretched to the whole screen - texts and pictures are distorted a little.\nOff: the slide keeps its proportions and is centered, the free area gets the border color.", _
			"Für Bildschirme, die nicht das 16:9-Format der Folien haben (z. B. 16:10, 4:3, 21:9).\nEin: Die Folie wird auf den ganzen Bildschirm gestreckt - Texte und Bilder werden etwas verzerrt.\nAus: Die Folie behält ihre Proportionen und wird zentriert, der freie Bereich erhält die Randfarbe.", _
			"Para pantallas que no tienen el formato 16:9 de las diapositivas (p. ej. 16:10, 4:3, 21:9).\nActivado: la diapositiva se estira a toda la pantalla - textos e imágenes se deforman un poco.\nDesactivado: la diapositiva mantiene sus proporciones y se centra, el área libre recibe el color del borde.", _
			"Pour les écrans qui n'ont pas le format 16:9 des diapositives (p. ex. 16:10, 4:3, 21:9).\nActivé : la diapositive est étirée sur tout l'écran - textes et images sont légèrement déformés.\nDésactivé : la diapositive garde ses proportions et est centrée, la zone libre prend la couleur de bordure.", _
			"Para telas que não têm o formato 16:9 dos slides (por exemplo 16:10, 4:3, 21:9).\nAtivado: o slide é esticado para a tela inteira - textos e imagens ficam um pouco distorcidos.\nDesativado: o slide mantém suas proporções e é centralizado, a área livre recebe a cor da borda.", _
			"适用于不是幻灯片 16:9 比例的屏幕（例如 16:10、4:3、21:9）。\n开启：幻灯片拉伸至整个屏幕 - 文字和图片会略微变形。\n关闭：幻灯片保持比例并居中，空白区域使用边框颜色。", _
			"Для экранов, формат которых отличается от 16:9 (например, 16:10, 4:3, 21:9).\nВкл.: слайд растягивается на весь экран - тексты и изображения немного искажаются.\nВыкл.: слайд сохраняет пропорции и центрируется, свободная область получает цвет рамки."], _
		["tip_defaults", _
			"Shows the values from the settings file of the screensaver again.\nThey are saved with OK - your own settings are then removed.", _
			"Zeigt wieder die Werte aus der Einstellungsdatei des Bildschirmschoners an.\nGespeichert wird mit OK - die eigenen Einstellungen werden dann entfernt.", _
			"Vuelve a mostrar los valores del archivo de configuración del protector de pantalla.\nSe guardan con Aceptar - entonces se eliminan sus propios ajustes.", _
			"Affiche à nouveau les valeurs du fichier de paramètres de l'écran de veille.\nElles sont enregistrées avec OK - vos propres réglages sont alors supprimés.", _
			"Mostra novamente os valores do arquivo de configuração do protetor de tela.\nSão salvos com OK - suas próprias configurações são então removidas.", _
			"重新显示屏幕保护程序设置文件中的值。\n点击“确定”后保存，您自己的设置将被删除。", _
			"Снова показывает значения из файла настроек заставки.\nСохраняются кнопкой ОК - ваши собственные настройки при этом удаляются."], _
		["tip_copyright", _
			"Click to open the project page", _
			"Klicken, um die Projektseite zu öffnen", _
			"Haga clic para abrir la página del proyecto", _
			"Cliquez pour ouvrir la page du projet", _
			"Clique para abrir a página do projeto", _
			"点击打开项目页面", _
			"Нажмите, чтобы открыть страницу проекта"], _
		["cancel", "Cancel", "Abbrechen", "Cancelar", "Annuler", "Cancelar", "取消", "Отмена"]]
Global $g_iLang = _GetLanguageIndex() ;column in $aLangText for the language of the Windows user interface

;$DefaultSettings (SET_0) was already read at the start, see the log file settings
;global settings: first read from the settings.ini of the default slide (SET_0), section [Global]; then the user settings
;of the settings dialog (registry, $REG_KEY) take precedence - see _ReadGlobalSetting()
;all values are integers (BorderColor: 0xAARRGGBB); a missing OR invalid value results in the default value

;registry key of the user settings from the settings dialog (per Windows user, HKCU needs no admin rights)
Global Const $REG_KEY_COMPANY = "HKCU\Software\CITRO Computer"
Global Const $REG_KEY = $REG_KEY_COMPANY & "\" & $s_guiname
;user settings saved under a former name are moved once to $REG_KEY (newest name first)
_MigrateRegKey($REG_KEY_COMPANY & "\CCCITROScreenSaver", $REG_KEY)
_MigrateRegKey($REG_KEY_COMPANY & "\CCScreenSaver", $REG_KEY)
;the global settings that can be changed in the settings dialog: index, name (settings.ini key = registry value name)
;and value range (BorderColor has no range, see _ValidateColor)
Global Enum $G_NEXTSPEED, $G_ANIMATE, $G_SPEEDIN, $G_SPEEDOUT, $G_RANDOM, $G_CROSSFADE, $G_BORDERCOLOR, $G_MULTIMONITOR, $G_STRETCH, $G_COUNT
Global Const $aGlobalKey[$G_COUNT] = ["NextSpeed", "Animate", "SpeedIn", "SpeedOut", "Random", "Crossfade", "BorderColor", "MultiMonitor", "Stretch"]
Global Const $aGlobalMin[$G_COUNT] = [5, 0, 5, 5, 0, 0, 0, 0, 0]
Global Const $aGlobalMax[$G_COUNT] = [60, 1, 30, 30, 1, 1, 0, 4, 1]
;values from settings.ini BEFORE the registry override - used by the settings dialog: button "Defaults" shows them, and
;only values that differ from them are stored in the registry (see _SaveUserSettings)
Global $g_aIniGlobal[$G_COUNT]

;NextSpeed: seconds per slide (5-60, default 15)
Global $i_NextSpeed = _ReadGlobalSetting($G_NEXTSPEED, 15)
LogFile("$i_NextSpeed:" & $i_NextSpeed)

;Animate: 0 = switch instantly, 1 = fade (default 0)
Global $b_animate = _ReadGlobalSetting($G_ANIMATE, 0)
LogFile("$b_animate:" & $b_animate)

;SpeedIn/SpeedOut (5..30): higher value = faster fade. The fades are time based (see _FadeAll), the value is converted
;linearly into the duration of the fade: 5 = 2 seconds (slowest) ... 30 = 0.5 seconds (fastest), 60 ms per step (see _FadeMs)
;   Speed  5 = 2000 ms,  10 = 1700 ms,  15 = 1400 ms,  20 = 1100 ms,  25 = 800 ms,  30 = 500 ms
;with Crossfade=1 the crossfade takes fade out + fade in together (1 to 4 seconds)
Global Const $FADE_MS_SLOW = 2000 ;duration at the lowest speed (SpeedIn/SpeedOut = 5)
Global Const $FADE_MS_FAST = 500 ;duration at the highest speed (SpeedIn/SpeedOut = 30)
Global $speedin = _ReadGlobalSetting($G_SPEEDIN, 5)
Global $i_FadeInMs = _FadeMs($speedin)
LogFile("$speedin:" & $speedin & " -> fade in " & $i_FadeInMs & " ms")

Global $speedout = _ReadGlobalSetting($G_SPEEDOUT, 5)
Global $i_FadeOutMs = _FadeMs($speedout)
LogFile("$speedout:" & $speedout & " -> fade out " & $i_FadeOutMs & " ms")

;Random: 0 = sequential, 1 = random order (default 0)
Global $randomslide = _ReadGlobalSetting($G_RANDOM, 0)
LogFile("$randomslide:" & $randomslide)

;Crossfade=1: the new slide is faded in directly over the old one (only used if Animate=1)
;Crossfade=0: old slide fades out to black, then the new slide fades in (previous behaviour, default)
Global $b_crossfade = _ReadGlobalSetting($G_CROSSFADE, 0)
LogFile("$b_crossfade:" & $b_crossfade)

;BorderColor: color of the borders when the screen does not have the 16:9 aspect ratio of the slides (e.g. 16:10, 4:3,
;21:9) - the slide is scaled uniformly and centered instead of being distorted. Format 0xAARRGGBB, alpha is ignored.
Global $i_BorderColor = _ReadGlobalSetting($G_BORDERCOLOR, 0xFF000000)
LogFile("$i_BorderColor:0x" & Hex($i_BorderColor, 8))

;MultiMonitor: 0 = slides on the primary monitor only (the other monitors stay black), 1 = the same slide on all monitors,
;2 = different slides on the monitors at the same time (default) - with 0/1/2 all monitors change their slides synchronously;
;3 = one monitor at a time: with every change the slide moves to the next monitor (left to right), see ScreenSaver()
;4 = moving slide: the slide moves slowly ($MOVE_PX_PER_SEC pixels per second) across all monitors from left to right and back,
;    inside the height that all monitors cover (never cut off); not suitable layouts use 3 instead (_MoveLayoutProblem),
;    the next slide appears at each turning point (fade or crossfade); NextSpeed is not used, see _MoveLeg()
Global $i_MultiMonitor = _ReadGlobalSetting($G_MULTIMONITOR, 2)
;MultiMonitor=4: speed of the moving slide in pixels per SECOND - the same on every computer, independent of the refresh
;rate of the monitors (60 Hz office monitor or 144/240 Hz gaming monitor). 120 px/s = 2 px per frame at 60 Hz (the speed
;chosen in the tests: 1 px per frame at 60 Hz was too slow), 3840 px = 32 s per way. See _MoveLeg()
Global Const $MOVE_PX_PER_SEC = 120
LogFile("$i_MultiMonitor:" & $i_MultiMonitor)

;Stretch: screens that do not have the 16:9 aspect ratio of the slides (e.g. 16:10, 4:3, 21:9)
;0 = the slide keeps its proportions and is centered, the free area gets the BorderColor (default)
;1 = the slide is stretched to the whole screen (texts and pictures are distorted a little), see _RenderSlide()
Global $b_stretch = _ReadGlobalSetting($G_STRETCH, 0)
LogFile("$b_stretch:" & $b_stretch)

;settings of the slide that is currently prepared - set by GetSlideSetting(), used by _RenderSlide()
;headline
Global $headlineposx
Global $headlineposy
Global $headlinesize
Global $headlinefont
Global $headlinespace
Global $headlinecolor
Global $headlinestyle

;text
Global $textposx
Global $textposy
Global $textsize
Global $textfont
Global $textspace
Global $textcolor
Global $textstyle

;center of the picture
Global $picturecenterx
Global $picturecentery

;picture
Global $maxpicturewidth
Global $maxpictureheight

;no call of GetSlideSetting() here: the values are set for every slide in ScreenSaver() right before it is rendered


;===============================================================================================================================
; RUNTIME DATA
;===============================================================================================================================
;displays = areas that show slides (one per monitor, or the preview area) - see _SetupDisplays()
Global Enum $DISP_X, $DISP_Y, $DISP_W, $DISP_H, $DISP_GROUP, $DISP_WND, $DISP_WNDTOP, $DISP_SLIDE, $DISP_MAX
Global $g_aDisp[1][$DISP_MAX] ;per display: position, size, resolution group, slide window, top window (crossfade), current slide
Global $g_iDispCount = 0
;resolution groups: the slides are rendered once per distinct display resolution - see _SetupSizeGroups()
Global $g_aGroupSize[1][2] ;per group: width, height
Global $g_iGroupCount = 0
Global $g_aSlideBmp[1][$numberofslides + 1] ;finished slides as GDI bitmaps (HBITMAP): [resolution group][slide], slides are
                                           ;1..$numberofslides, index 0 is not used; created once when preparing the slides
Global $g_aSlideShown[$numberofslides + 1] ;random order: True for every slide already shown in the current round, see _NextRandomSlide()
Global $h_Main_Timer, $h_ScrBackgroundWindow
Global $b_ScreenSaverMode = False ;True while running as real screensaver (/s), False in preview mode (/p)
Global $i_LastInputBaseline = 0 ;tick count of the last user input when the screensaver started (GetLastInputInfo)
Global $b_PreviewNoLayered = False ;True in preview mode on Windows 7 and older (no layered child windows), see ScreenSaver()
Global $id_PreviewPic = 0 ;picture control that shows the slide in that case, see _ShowSlideStatic()
Global $CANVAS_X = _WinAPI_GetSystemMetrics($SM_XVIRTUALSCREEN)
Global $CANVAS_Y = _WinAPI_GetSystemMetrics($SM_YVIRTUALSCREEN)
;virtual screen = all monitors; real pixels thanks to DPI awareness (no more "* 2" workaround for different scaling)
Global $CANVAS_WIDTH = _WinAPI_GetSystemMetrics($SM_CXVIRTUALSCREEN)
Global $CANVAS_HEIGHT = _WinAPI_GetSystemMetrics($SM_CYVIRTUALSCREEN)

;variables for the evaluation of the command line
Global $a_result, $hWndParent
Global $tPreviewRect, $previewwidth, $previewhight

;===============================================================================================================================
; MAIN PROGRAM - evaluate the command line and start the matching mode
;===============================================================================================================================
_GDIPlus_Startup()
OnAutoItExitRegister("OnAutoItExit") ;since AutoIt 3.3 OnAutoItExit() is no longer called automatically

;commandline arguments - no @Compiled check needed here, the script already exits at startup if it is not compiled
;https://docs.microsoft.com/de-de/troubleshoot/windows/win32/screen-saver-command-line
If $CmdLine[0] = 0 Then ;no commandline arguments - show the settings dialog box
	Logfile("No parameters, showing settings")
	Settings(0)
	Exit
ElseIf StringLeft(StringLower($CmdLine[1]), 2) = "/c" Then ;Show the Settings dialog box - variants: "/c", "/c:hwnd" and "/c hwnd"
	$hWndParent = 0
	If StringLeft(StringLower($CmdLine[1]), 3) = "/c:" Then ;"/c:hwnd" - one parameter
		$a_result = StringSplit($CmdLine[1], ":", 1)
		$hWndParent = Number(StringStripWS($a_result[2], 8))
	ElseIf $CmdLine[0] >= 2 Then ;"/c hwnd" - hwnd as second parameter
		$hWndParent = Number(StringStripWS($CmdLine[2], 8))
	EndIf
	If $hWndParent > 0 And WinExists(HWnd($hWndParent)) Then
		Logfile("Parameter /c with window " & $hWndParent & ", showing settings modal")
		Settings(HWnd($hWndParent))
	Else
		;"/c" without hwnd (or with an invalid one) - show the settings dialog on its own, like without parameters
		Logfile("Parameter /c without valid window, showing settings")
		Settings(0)
	EndIf
	Exit
ElseIf $CmdLine[0] = 1 And StringLower($CmdLine[1]) = "/s" Then ;one commandline argument /s - Run the Screen Saver
	Logfile("One parameter /s, starting screensaver")
	_WinAPI_ShowCursor(0)
	ScreenSaver()
	Exit
ElseIf $CmdLine[0] = 2 And StringLower($CmdLine[1]) = "/p" Then ;two commandline argument, the first is /p
	Logfile("Two parameters, first is /p, preview mode")
	If WinExists(HWnd($CmdLine[2])) Then
		Logfile("Two parameters, second is " & $CmdLine[2] & " and a matching window exists")
		;size of the preview area = client area of the preview window (real pixels thanks to DPI awareness,
		;replaces the old workaround that guessed the scaling from the window position)
		$tPreviewRect = _WinAPI_GetClientRect(HWnd($CmdLine[2]))
		$previewwidth = DllStructGetData($tPreviewRect, "Right") - DllStructGetData($tPreviewRect, "Left")
		$previewhight = DllStructGetData($tPreviewRect, "Bottom") - DllStructGetData($tPreviewRect, "Top")
		Logfile("Preview size: " & $previewwidth & "x" & $previewhight)
		ScreenSaver($previewwidth, $previewhight, HWnd($CmdLine[2]))
		Exit
	Else
		Logfile("Error: two parameters, second is " & $CmdLine[2] & " but no matching window exists")
		Exit
	EndIf
Else
	Logfile("Invalid parameters: " & $CmdLineRaw) ;$CmdLine is an array and would be logged as an empty string
	Exit
EndIf

;===============================================================================================================================
; SETTINGS DIALOG
;===============================================================================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: Settings
; Description ...: Shows the settings dialog in the language of the Windows user interface:
;                  - header with name and version, footer with the copyright (former "About" dialog; a click on it opens
;                    the mail program)
;                  - the global settings NextSpeed, Random, Animate, Crossfade, SpeedIn, SpeedOut, MultiMonitor, Stretch and
;                    BorderColor (color picker); they are stored per Windows user in the registry ($REG_KEY) and take
;                    precedence over [Global] in settings.ini (see _ReadGlobalSetting)
;                  - buttons: "Defaults" shows the values of settings.ini again, "OK" saves (_SaveUserSettings), "Cancel",
;                    Esc and the close button discard the changes
;                  The former buttons "Preview" and "About" were removed - Windows shows a preview in its screensaver dialog.
;                  Parameters: $h_ParentHwnd - window passed with /c (the dialog is then modal to the Windows screensaver dialog),
;                              0 = no parent window
; ===============================================================================================================================
Func Settings($h_ParentHwnd = 0)
	Logfile("Starting settings with parameter $h_ParentHwnd= " & $h_ParentHwnd)
	Local $h_GUI, $h_ParentHwndParent = 0
	Local $a_pos, $middle_x = -1, $middle_y = -1 ;-1 = centered on the screen (GUICreate default)
	Local $bParentDisabled = False

	;the process is DPI aware, so the dialog is not scaled by Windows anymore - the layout is given in 96 DPI units ($iW,
	;$iH and all positions) and scaled with _DPI(); fonts are given in points and are scaled automatically
	Local Const $iW = 440, $iH = 630
	Local Const $COLOR_CITRO = 0x007DA3
	Local $settingsguiwidth = _DPI($iW)
	Local $settingsguiheight = _DPI($iH)

	If $h_ParentHwnd <> 0 Then
		;the hwnd passed with /c is usually a child window of the screensaver dialog - use the dialog itself as parent.
		;If it has no parent (top-level window), use the passed window directly.
		$h_ParentHwndParent = _WinAPI_GetParent($h_ParentHwnd)
		If $h_ParentHwndParent = 0 Then $h_ParentHwndParent = $h_ParentHwnd
		Logfile("Parent window for the settings dialog: " & $h_ParentHwndParent)

		;center the settings dialog on the parent window (its left/top corner = parent center - half the dialog size)
		$a_pos = WinGetPos($h_ParentHwndParent)
		If IsArray($a_pos) Then
			$middle_x = Round($a_pos[0] + ($a_pos[2] - $settingsguiwidth) / 2)
			$middle_y = Round($a_pos[1] + ($a_pos[3] - $settingsguiheight) / 2)
			;keep the dialog on the (virtual) screen if the parent window is partly outside
			Local $iScreenX = _WinAPI_GetSystemMetrics($SM_XVIRTUALSCREEN)
			Local $iScreenY = _WinAPI_GetSystemMetrics($SM_YVIRTUALSCREEN)
			Local $iScreenW = _WinAPI_GetSystemMetrics($SM_CXVIRTUALSCREEN)
			Local $iScreenH = _WinAPI_GetSystemMetrics($SM_CYVIRTUALSCREEN)
			If $middle_x > $iScreenX + $iScreenW - $settingsguiwidth Then $middle_x = $iScreenX + $iScreenW - $settingsguiwidth
			If $middle_y > $iScreenY + $iScreenH - $settingsguiheight Then $middle_y = $iScreenY + $iScreenH - $settingsguiheight
			If $middle_x < $iScreenX Then $middle_x = $iScreenX
			If $middle_y < $iScreenY Then $middle_y = $iScreenY
		Else
			Logfile("Position of the parent window could not be determined, centering the settings dialog on the screen")
		EndIf

		;modal: disable the parent window while the settings dialog is open
		WinSetState($h_ParentHwndParent, "", @SW_DISABLE)
		$bParentDisabled = True
		$h_GUI = GUICreate($s_DisplayName, $settingsguiwidth, $settingsguiheight, $middle_x, $middle_y, BitOR($WS_CAPTION, $WS_SYSMENU), _
				BitOR($WS_EX_TOPMOST, $WS_EX_TOOLWINDOW), $h_ParentHwndParent)
	Else
		$h_GUI = GUICreate($s_DisplayName, $settingsguiwidth, $settingsguiheight, -1, -1, BitOR($WS_CAPTION, $WS_SYSMENU), _
				BitOR($WS_EX_TOPMOST, $WS_EX_TOOLWINDOW))
	EndIf
	GUISetFont(9, 400, 0, "Segoe UI", $h_GUI)

	;--- header: name and version on the CITRO color
	;the background label is disabled, so it takes no clicks and no focus; the text labels have the same background color
	GUICtrlCreateLabel("", 0, 0, $settingsguiwidth, _DPI(72))
	GUICtrlSetBkColor(-1, $COLOR_CITRO)
	GUICtrlSetState(-1, $GUI_DISABLE)
	;label height 36 for the 18 pt font (about 32 px incl. descenders at 96 DPI)
	GUICtrlCreateLabel($s_DisplayName, _DPI(16), _DPI(10), _DPI($iW - 32), _DPI(36))
	GUICtrlSetFont(-1, 18, 700, 0, "Segoe UI")
	GUICtrlSetColor(-1, 0xFFFFFF)
	GUICtrlSetBkColor(-1, $COLOR_CITRO)
	;always compiled here - the script exits at startup if it is not compiled
	GUICtrlCreateLabel(_Lng("version") & " " & FileGetVersion(@ScriptFullPath), _DPI(16), _DPI(46), _DPI($iW - 32), _DPI(18))
	GUICtrlSetColor(-1, 0xFFFFFF)
	GUICtrlSetBkColor(-1, $COLOR_CITRO)

	;--- group "Slides": NextSpeed (slider + value) and Random
	;all labels are placed ABOVE their control over the full width, so long translations fit
	;every setting has a tooltip (label and control), title = name of the setting, see _SetTip()
	GUICtrlCreateGroup(_Lng("grp_slides"), _DPI(12), _DPI(84), _DPI($iW - 24), _DPI(106))
	Local $id_NextSpeedLbl = GUICtrlCreateLabel(_Lng("nextspeed"), _DPI(24), _DPI(106), _DPI($iW - 140), _DPI(18))
	Local $id_NextSpeedVal = GUICtrlCreateLabel("", _DPI($iW - 116), _DPI(106), _DPI(92), _DPI(18), $SS_RIGHT)
	Local $id_NextSpeed = GUICtrlCreateSlider(_DPI(18), _DPI(126), _DPI($iW - 36), _DPI(28))
	GUICtrlSetLimit(-1, $aGlobalMax[$G_NEXTSPEED], $aGlobalMin[$G_NEXTSPEED])
	_SetTip($id_NextSpeedLbl, "tip_nextspeed", "nextspeed")
	_SetTip($id_NextSpeedVal, "tip_nextspeed", "nextspeed")
	_SetTip($id_NextSpeed, "tip_nextspeed", "nextspeed")
	Local $id_Random = GUICtrlCreateCheckbox(_Lng("random"), _DPI(24), _DPI(160), _DPI($iW - 48), _DPI(20))
	_SetTip($id_Random, "tip_random", "random")
	GUICtrlCreateGroup("", -99, -99, 1, 1) ;end of the group

	;--- group "Transition": Animate, Crossfade (indented, depends on Animate), SpeedIn and SpeedOut
	;SpeedIn/SpeedOut: slider from "slow" (left, value 5) to "fast" (right, value 30); the value label on the right of
	;the title shows the resulting duration of the fade in seconds (2.00 ... 0.50 s, see _FadeSecText)
	GUICtrlCreateGroup(_Lng("grp_transition"), _DPI(12), _DPI(198), _DPI($iW - 24), _DPI(186))
	Local $id_Animate = GUICtrlCreateCheckbox(_Lng("animate"), _DPI(24), _DPI(220), _DPI($iW - 48), _DPI(20))
	_SetTip($id_Animate, "tip_animate", "animate")
	;Crossfade: checkbox WITHOUT text plus a separate label - the checkbox is disabled while Animate is off, and Windows
	;shows no tooltip for a disabled control; the label stays enabled (only gray, see _SetLabelActive), so its tooltip
	;still explains the setting. A click on the label toggles the checkbox (like the text of a normal checkbox).
	Local $id_Crossfade = GUICtrlCreateCheckbox("", _DPI(44), _DPI(244), _DPI(16), _DPI(20))
	Local $id_CrossfadeLbl = GUICtrlCreateLabel(_Lng("crossfade"), _DPI(63), _DPI(246), _DPI($iW - 87), _DPI(18))
	_SetTip($id_Crossfade, "tip_crossfade", "crossfade")
	_SetTip($id_CrossfadeLbl, "tip_crossfade", "crossfade")
	Local $id_SpeedInLbl = GUICtrlCreateLabel(_Lng("speedin"), _DPI(24), _DPI(272), _DPI($iW - 140), _DPI(18))
	Local $id_SpeedInVal = GUICtrlCreateLabel("", _DPI($iW - 116), _DPI(272), _DPI(92), _DPI(18), $SS_RIGHT)
	Local $id_SpeedInSlow = GUICtrlCreateLabel(_Lng("slow"), _DPI(24), _DPI(298), _DPI(76), _DPI(18), $SS_RIGHT)
	Local $id_SpeedIn = GUICtrlCreateSlider(_DPI(104), _DPI(292), _DPI($iW - 208), _DPI(28))
	GUICtrlSetLimit(-1, $aGlobalMax[$G_SPEEDIN], $aGlobalMin[$G_SPEEDIN])
	Local $id_SpeedInFast = GUICtrlCreateLabel(_Lng("fast"), _DPI($iW - 100), _DPI(298), _DPI(76), _DPI(18))
	_SetTip($id_SpeedInLbl, "tip_speedin", "speedin")
	_SetTip($id_SpeedInVal, "tip_speedin", "speedin")
	_SetTip($id_SpeedInSlow, "tip_speedin", "speedin")
	_SetTip($id_SpeedIn, "tip_speedin", "speedin")
	_SetTip($id_SpeedInFast, "tip_speedin", "speedin")
	Local $id_SpeedOutLbl = GUICtrlCreateLabel(_Lng("speedout"), _DPI(24), _DPI(326), _DPI($iW - 140), _DPI(18))
	Local $id_SpeedOutVal = GUICtrlCreateLabel("", _DPI($iW - 116), _DPI(326), _DPI(92), _DPI(18), $SS_RIGHT)
	Local $id_SpeedOutSlow = GUICtrlCreateLabel(_Lng("slow"), _DPI(24), _DPI(352), _DPI(76), _DPI(18), $SS_RIGHT)
	Local $id_SpeedOut = GUICtrlCreateSlider(_DPI(104), _DPI(346), _DPI($iW - 208), _DPI(28))
	GUICtrlSetLimit(-1, $aGlobalMax[$G_SPEEDOUT], $aGlobalMin[$G_SPEEDOUT])
	Local $id_SpeedOutFast = GUICtrlCreateLabel(_Lng("fast"), _DPI($iW - 100), _DPI(352), _DPI(76), _DPI(18))
	_SetTip($id_SpeedOutLbl, "tip_speedout", "speedout")
	_SetTip($id_SpeedOutVal, "tip_speedout", "speedout")
	_SetTip($id_SpeedOutSlow, "tip_speedout", "speedout")
	_SetTip($id_SpeedOut, "tip_speedout", "speedout")
	_SetTip($id_SpeedOutFast, "tip_speedout", "speedout")
	GUICtrlCreateGroup("", -99, -99, 1, 1)

	;--- group "Displays": MultiMonitor (drop down list) and BorderColor (color field + button for the color picker)
	GUICtrlCreateGroup(_Lng("grp_display"), _DPI(12), _DPI(392), _DPI($iW - 24), _DPI(160))
	Local $id_MultiMonitorLbl = GUICtrlCreateLabel(_Lng("multimon"), _DPI(24), _DPI(414), _DPI($iW - 48), _DPI(18))
	Local $id_MultiMonitor = GUICtrlCreateCombo("", _DPI(24), _DPI(434), _DPI($iW - 48), _DPI(24), BitOR($CBS_DROPDOWNLIST, $WS_VSCROLL))
	;the entries of the list in the order of the values 0, 1, 2, 3, 4 - the selected text is converted back into the value
	Local $aMultiMonitorText[5] = [_Lng("mm0"), _Lng("mm1"), _Lng("mm2"), _Lng("mm3"), _Lng("mm4")]
	;the list itself is filled (and the entry selected) by _SettingsShowValues
	_SetTip($id_MultiMonitorLbl, "tip_multimon", "multimon")
	_SetTip($id_MultiMonitor, "tip_multimon", "multimon")
	;Stretch: checkbox; the border color is only used without stretching, so it is disabled while Stretch is checked
	Local $id_Stretch = GUICtrlCreateCheckbox(_Lng("stretch"), _DPI(24), _DPI(466), _DPI($iW - 48), _DPI(20))
	_SetTip($id_Stretch, "tip_stretch", "stretch")
	Local $id_BorderLbl = GUICtrlCreateLabel(_Lng("bordercolor"), _DPI(24), _DPI(496), _DPI($iW - 48), _DPI(18))
	Local $id_BorderSwatch = GUICtrlCreateLabel("", _DPI(24), _DPI(516), _DPI(44), _DPI(24), -1, $WS_EX_STATICEDGE)
	Local $id_BorderChoose = GUICtrlCreateButton(_Lng("choose"), _DPI(76), _DPI(515), _DPI(140), _DPI(26))
	_SetTip($id_BorderLbl, "tip_bordercolor", "bordercolor")
	_SetTip($id_BorderSwatch, "tip_bordercolor", "bordercolor")
	_SetTip($id_BorderChoose, "tip_bordercolor", "bordercolor")
	GUICtrlCreateGroup("", -99, -99, 1, 1)

	;--- footer: copyright (former "About" dialog) - a click opens the project page
	Local $id_Copyright = GUICtrlCreateLabel("© 2021-2026 Markus Debus - " & StringReplace($PROJECT_URL, "https://", ""), _DPI(16), _DPI(560), _DPI($iW - 32), _DPI(18))
	GUICtrlSetColor(-1, $COLOR_CITRO)
	GUICtrlSetCursor(-1, 0) ;0 = hand cursor
	_SetTip($id_Copyright, "tip_copyright")

	;--- buttons: "Defaults" on the left, "OK" (default button, Enter) and "Cancel" on the right
	Local $id_Defaults = GUICtrlCreateButton(_Lng("defaults"), _DPI(12), _DPI(588), _DPI(120), _DPI(30))
	_SetTip($id_Defaults, "tip_defaults", "defaults")
	Local $id_OK = GUICtrlCreateButton(_Lng("ok"), _DPI($iW - 220), _DPI(588), _DPI(100), _DPI(30), $BS_DEFPUSHBUTTON)
	Local $id_Cancel = GUICtrlCreateButton(_Lng("cancel"), _DPI($iW - 112), _DPI(588), _DPI(100), _DPI(30))

	;control ids in the order of the $G_* indexes - used to show and read the values (BorderColor: the color field)
	Local $aCtrl[$G_COUNT] = [$id_NextSpeed, $id_Animate, $id_SpeedIn, $id_SpeedOut, $id_Random, $id_Crossfade, $id_BorderSwatch, $id_MultiMonitor, $id_Stretch]
	;current values = what the screensaver uses: settings.ini, overridden by the registry
	Local $aValue[$G_COUNT] = [$i_NextSpeed, $b_animate, $speedin, $speedout, $randomslide, $b_crossfade, $i_BorderColor, $i_MultiMonitor, $b_stretch]
	_SettingsShowValues($aCtrl, $aValue, $aMultiMonitorText)
	GUISetState(@SW_SHOW, $h_GUI)

	;the value labels (NextSpeed, SpeedIn, SpeedOut) and the enabled state are updated in the loop: sliders change their value while they are
	;dragged (GUIGetMsg only reports the end of the move), the -1 start values force the first update
	Local $iNow, $iLastNext = -1, $iLastIn = -1, $iLastOut = -1, $iLastAnimate = -1, $iLastStretch = -1, $iLastMove = -1, $iState, $vColor
	While 1
		$iNow = GUICtrlRead($id_NextSpeed)
		If $iNow <> $iLastNext And $iLastMove <> 1 Then
			GUICtrlSetData($id_NextSpeedVal, $iNow & " " & _Lng("sec"))
			$iLastNext = $iNow
		EndIf
		;SpeedIn/SpeedOut: duration of the fade in seconds
		$iNow = GUICtrlRead($id_SpeedIn)
		If $iNow <> $iLastIn Then
			GUICtrlSetData($id_SpeedInVal, _FadeSecText($iNow))
			$iLastIn = $iNow
		EndIf
		$iNow = GUICtrlRead($id_SpeedOut)
		If $iNow <> $iLastOut Then
			GUICtrlSetData($id_SpeedOutVal, _FadeSecText($iNow))
			$iLastOut = $iNow
		EndIf
		;Crossfade, SpeedIn and SpeedOut only have an effect with Animate=1 - disable them otherwise
		$iNow = (GUICtrlRead($id_Animate) = $GUI_CHECKED) ? 1 : 0
		If $iNow <> $iLastAnimate Then
			;checkbox and sliders are disabled; the LABELS stay enabled and are only shown in gray (_SetLabelActive), because
			;Windows shows no tooltip for a disabled control - so the explanation stays available on the labels
			$iState = ($iNow = 1) ? $GUI_ENABLE : $GUI_DISABLE
			GUICtrlSetState($id_Crossfade, $iState)
			_SetLabelActive($id_CrossfadeLbl, $iNow = 1)
			GUICtrlSetState($id_SpeedIn, $iState)
			GUICtrlSetState($id_SpeedOut, $iState)
			_SetLabelActive($id_SpeedInLbl, $iNow = 1)
			_SetLabelActive($id_SpeedInVal, $iNow = 1)
			_SetLabelActive($id_SpeedInSlow, $iNow = 1)
			_SetLabelActive($id_SpeedInFast, $iNow = 1)
			_SetLabelActive($id_SpeedOutLbl, $iNow = 1)
			_SetLabelActive($id_SpeedOutVal, $iNow = 1)
			_SetLabelActive($id_SpeedOutSlow, $iNow = 1)
			_SetLabelActive($id_SpeedOutFast, $iNow = 1)
			$iLastAnimate = $iNow
		EndIf
		;NextSpeed is not used with MultiMonitor=4 (moving slide, the slide changes at the turning points) - disable it
		$iNow = (GUICtrlRead($id_MultiMonitor) == $aMultiMonitorText[4]) ? 1 : 0
		If $iNow <> $iLastMove Then
			;slider disabled, labels only gray (tooltip stays available, see above); the value shows a dash instead of a
			;number that would not be used - $iLastNext = -1 shows the number again when the mode is changed back
			GUICtrlSetState($id_NextSpeed, ($iNow = 1) ? $GUI_DISABLE : $GUI_ENABLE)
			_SetLabelActive($id_NextSpeedLbl, $iNow = 0)
			_SetLabelActive($id_NextSpeedVal, $iNow = 0)
			If $iNow = 1 Then
				GUICtrlSetData($id_NextSpeedVal, "-")
			Else
				$iLastNext = -1
			EndIf
			$iLastMove = $iNow
		EndIf
		;the border color is only used without stretching - disable it while Stretch is checked
		$iNow = (GUICtrlRead($id_Stretch) = $GUI_CHECKED) ? 1 : 0
		If $iNow <> $iLastStretch Then
			$iState = ($iNow = 1) ? $GUI_DISABLE : $GUI_ENABLE
			_SetLabelActive($id_BorderLbl, $iNow = 0) ;label only gray - tooltip stays available
			GUICtrlSetState($id_BorderSwatch, $iState)
			GUICtrlSetState($id_BorderChoose, $iState)
			$iLastStretch = $iNow
		EndIf

		Switch GUIGetMsg()
			Case $GUI_EVENT_CLOSE, $id_Cancel
				;close button, Esc or "Cancel" - discard the changes
				Logfile("Settings dialog closed without saving")
				ExitLoop
			Case $id_OK
				_SettingsReadValues($aCtrl, $aValue, $aMultiMonitorText)
				_SaveUserSettings($aValue)
				ExitLoop
			Case $id_Defaults
				;show the values of settings.ini again - saved (= user settings deleted) only with "OK"
				Logfile("Defaults button: showing the values of settings.ini")
				$aValue = $g_aIniGlobal
				_SettingsShowValues($aCtrl, $aValue, $aMultiMonitorText)
			Case $id_BorderChoose
				;Windows color picker: start color and result as RGB (return type 2 = "0xRRGGBB"), @error = cancelled
				$vColor = _ChooseColor(2, BitAND($aValue[$G_BORDERCOLOR], 0xFFFFFF), 2, $h_GUI)
				If Not @error Then
					;alpha is always opaque (0xFF), see BorderColor
					$aValue[$G_BORDERCOLOR] = BitOR(Dec(StringTrimLeft($vColor, 2)), 0xFF000000)
					GUICtrlSetBkColor($id_BorderSwatch, BitAND($aValue[$G_BORDERCOLOR], 0xFFFFFF))
					Logfile("Border color chosen: 0x" & Hex($aValue[$G_BORDERCOLOR], 8))
				EndIf
			Case $id_CrossfadeLbl
				;click on the text of the crossfade checkbox: toggle it - only while the checkbox is enabled (Animate on)
				If BitAND(GUICtrlGetState($id_Crossfade), $GUI_ENABLE) Then
					GUICtrlSetState($id_Crossfade, (GUICtrlRead($id_Crossfade) = $GUI_CHECKED) ? $GUI_UNCHECKED : $GUI_CHECKED)
				EndIf
			Case $id_Copyright
				ShellExecute($PROJECT_URL)
		EndSwitch
	WEnd

	;only re-enable the parent if it was really disabled above - WinSetState("", ...) would affect the active window
	If $bParentDisabled Then WinSetState($h_ParentHwndParent, "", @SW_ENABLE)
	GUIDelete($h_GUI)
	Exit
EndFunc   ;==>Settings

; #FUNCTION# ====================================================================================================================
; Name...........: _FadeSecText
; Description ...: Text for the value label of the SpeedIn/SpeedOut sliders: duration of the fade in seconds with two decimals
;                  (the steps are 60 ms, with one decimal neighbouring positions would show the same value) and the decimal
;                  separator of the dialog language ("decsep" in $aLangText), e.g. "1,70 s" / "1.70 s"
; ===============================================================================================================================
Func _FadeSecText($iSpeed)
	Return StringReplace(StringFormat("%.2f", _FadeMs($iSpeed) / 1000), ".", _Lng("decsep")) & " " & _Lng("sec")
EndFunc   ;==>_FadeSecText

; #FUNCTION# ====================================================================================================================
; Name...........: _SetLabelActive
; Description ...: Shows a label of the settings dialog as active (normal text color) or inactive (gray). The label is NOT
;                  disabled: Windows shows no tooltip for a disabled control, so disabling would hide the explanation of
;                  WHY the setting is not available (e.g. the display time with MultiMonitor=4).
; ===============================================================================================================================
Func _SetLabelActive($id, $bActive)
	GUICtrlSetColor($id, $bActive ? 0x000000 : 0x6D6D6D) ;0x6D6D6D = gray text color of Windows 10/11
EndFunc   ;==>_SetLabelActive

; #FUNCTION# ====================================================================================================================
; Name...........: _SetTip
; Description ...: Sets the tooltip $sTipKey (text in $aLangText, "\n" = line break) for the control $id of the settings dialog;
;                  $sTitleKey: optional title of the tooltip (normally the name of the setting)
;                  Note: Windows shows no tooltips for disabled controls - so the labels of unavailable settings are not
;                  disabled but only shown in gray (_SetLabelActive), their tooltips stay available
; ===============================================================================================================================
Func _SetTip($id, $sTipKey, $sTitleKey = "")
	If $sTitleKey = "" Then
		GUICtrlSetTip($id, _Lng($sTipKey))
	Else
		GUICtrlSetTip($id, _Lng($sTipKey), _Lng($sTitleKey))
	EndIf
EndFunc   ;==>_SetTip

; #FUNCTION# ====================================================================================================================
; Name...........: _SettingsShowValues
; Description ...: Shows the values $aValue (indexes $G_*) in the controls $aCtrl of the settings dialog
; ===============================================================================================================================
Func _SettingsShowValues(ByRef $aCtrl, ByRef $aValue, ByRef $aMultiMonitorText)
	GUICtrlSetData($aCtrl[$G_NEXTSPEED], $aValue[$G_NEXTSPEED])
	GUICtrlSetData($aCtrl[$G_SPEEDIN], $aValue[$G_SPEEDIN])
	GUICtrlSetData($aCtrl[$G_SPEEDOUT], $aValue[$G_SPEEDOUT])
	GUICtrlSetState($aCtrl[$G_ANIMATE], ($aValue[$G_ANIMATE] = 1) ? $GUI_CHECKED : $GUI_UNCHECKED)
	GUICtrlSetState($aCtrl[$G_RANDOM], ($aValue[$G_RANDOM] = 1) ? $GUI_CHECKED : $GUI_UNCHECKED)
	GUICtrlSetState($aCtrl[$G_CROSSFADE], ($aValue[$G_CROSSFADE] = 1) ? $GUI_CHECKED : $GUI_UNCHECKED)
	GUICtrlSetState($aCtrl[$G_STRETCH], ($aValue[$G_STRETCH] = 1) ? $GUI_CHECKED : $GUI_UNCHECKED)
	;GUICtrlSetBkColor expects RGB without alpha
	GUICtrlSetBkColor($aCtrl[$G_BORDERCOLOR], BitAND($aValue[$G_BORDERCOLOR], 0xFFFFFF))
	;drop down list: GUICtrlSetData with a text that does NOT start with "|" ADDS an entry (it does not select it) - so the
	;list is rebuilt ("|" at the start = replace all entries) and the entry is selected with the 3rd parameter (default)
	Local $sList = ""
	For $i = 0 To UBound($aMultiMonitorText) - 1
		$sList &= "|" & $aMultiMonitorText[$i]
	Next
	GUICtrlSetData($aCtrl[$G_MULTIMONITOR], $sList, $aMultiMonitorText[$aValue[$G_MULTIMONITOR]])
EndFunc   ;==>_SettingsShowValues

; #FUNCTION# ====================================================================================================================
; Name...........: _SettingsReadValues
; Description ...: Reads the values from the controls $aCtrl of the settings dialog into $aValue (indexes $G_*);
;                  BorderColor is not read from a control - $aValue[$G_BORDERCOLOR] is set by the color picker
; ===============================================================================================================================
Func _SettingsReadValues(ByRef $aCtrl, ByRef $aValue, ByRef $aMultiMonitorText)
	$aValue[$G_NEXTSPEED] = Int(GUICtrlRead($aCtrl[$G_NEXTSPEED]))
	$aValue[$G_SPEEDIN] = Int(GUICtrlRead($aCtrl[$G_SPEEDIN]))
	$aValue[$G_SPEEDOUT] = Int(GUICtrlRead($aCtrl[$G_SPEEDOUT]))
	$aValue[$G_ANIMATE] = (GUICtrlRead($aCtrl[$G_ANIMATE]) = $GUI_CHECKED) ? 1 : 0
	$aValue[$G_RANDOM] = (GUICtrlRead($aCtrl[$G_RANDOM]) = $GUI_CHECKED) ? 1 : 0
	$aValue[$G_CROSSFADE] = (GUICtrlRead($aCtrl[$G_CROSSFADE]) = $GUI_CHECKED) ? 1 : 0
	$aValue[$G_STRETCH] = (GUICtrlRead($aCtrl[$G_STRETCH]) = $GUI_CHECKED) ? 1 : 0
	;drop down list: convert the selected text back into the value 0, 1 or 2
	Local $sText = GUICtrlRead($aCtrl[$G_MULTIMONITOR])
	For $i = 0 To UBound($aMultiMonitorText) - 1
		If $sText == $aMultiMonitorText[$i] Then $aValue[$G_MULTIMONITOR] = $i
	Next
	Logfile("Settings dialog: MultiMonitor list shows """ & $sText & """ -> value " & $aValue[$G_MULTIMONITOR])
EndFunc   ;==>_SettingsReadValues

; #FUNCTION# ====================================================================================================================
; Name...........: _SaveUserSettings
; Description ...: Saves the values of the settings dialog in the registry ($REG_KEY). Only values that differ from settings.ini
;                  are stored; a value equal to settings.ini is deleted from the registry, so a later change of settings.ini
;                  (new build) takes effect again for it. If no value is left, the key (and the empty company key) is deleted.
;                  Numbers are stored as REG_DWORD, BorderColor as REG_SZ "0xAARRGGBB" (same format as in settings.ini).
; ===============================================================================================================================
Func _SaveUserSettings(ByRef $aValue)
	For $i = 0 To $G_COUNT - 1
		If $aValue[$i] = $g_aIniGlobal[$i] Then
			RegDelete($REG_KEY, $aGlobalKey[$i]) ;returns 0 if the value does not exist - nothing to do then
			Logfile("User setting " & $aGlobalKey[$i] & ": same as settings.ini, not stored")
		ElseIf $i = $G_BORDERCOLOR Then
			If Not RegWrite($REG_KEY, $aGlobalKey[$i], "REG_SZ", "0x" & Hex($aValue[$i], 8)) Then _
					Logfile("Error: user setting " & $aGlobalKey[$i] & " could not be written to " & $REG_KEY)
			Logfile("User setting " & $aGlobalKey[$i] & "=0x" & Hex($aValue[$i], 8))
		Else
			If Not RegWrite($REG_KEY, $aGlobalKey[$i], "REG_DWORD", $aValue[$i]) Then _
					Logfile("Error: user setting " & $aGlobalKey[$i] & " could not be written to " & $REG_KEY)
			Logfile("User setting " & $aGlobalKey[$i] & "=" & $aValue[$i])
		EndIf
	Next

	;no user setting left: remove the key, and the company key if it is empty now (no values, no other sub keys)
	RegEnumVal($REG_KEY, 1)
	If @error Then
		RegDelete($REG_KEY)
		RegEnumVal($REG_KEY_COMPANY, 1)
		If @error Then
			RegEnumKey($REG_KEY_COMPANY, 1)
			If @error Then RegDelete($REG_KEY_COMPANY)
		EndIf
		Logfile("No user settings left, registry key removed: " & $REG_KEY)
	EndIf
EndFunc   ;==>_SaveUserSettings

;===============================================================================================================================
; SCREENSAVER
;===============================================================================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: ScreenSaver
; Description ...: Runs the slideshow until the user ends it (screensaver mode) or the preview is closed (preview mode):
;                  determine the displays, prepare the slides, create the windows, then show and change the slides.
;                  Parameters: $width, $height - size of the preview area (only used in preview mode)
;                              $hwnd           - 0 = screensaver mode (all monitors, ended by any input),
;                                                otherwise preview mode: window of the Windows screensaver dialog to draw into
; ===============================================================================================================================
Func ScreenSaver($width = @DesktopWidth, $height = @DesktopHeight, $hwnd = 0)
	Logfile("Screensaver start with $hwnd=" & $hwnd)

	Local Const $defaultbgresource = "JPG_0-BG"
	Local Const $defaultpicresource = "JPG_0"
	Local Const $defaulttxtresource = "TXT_0"

	Local $counter, $iSlideId, $d, $g, $bgresource, $picresource, $txtresource ;loop counters (slide, display, resolution group), folder number, resource names
	Local $hBg, $hPic, $text, $aLines, $linecounter ;background / picture (GDI+ images), text of lines.txt and its lines
	Local $parent_PID = 0, $child_PID ;preview mode: process of the Windows screensaver dialog and its children

	$b_ScreenSaverMode = False ;set to True below in real screensaver mode, stays False in preview mode

	;layered CHILD windows are only supported from Windows 8 on (build 9200). The preview (/p) is a child window of the
	;screensaver dialog, so on Windows 7 and older the preview uses a normal child window with a picture control instead
	;(no fades, slides are switched instantly). The real screensaver uses top-level windows, which work on Windows 7 as well.
	$b_PreviewNoLayered = ($hwnd <> 0 And @OSBuild < 9200)
	If $b_PreviewNoLayered Then Logfile("Windows build " & @OSBuild & " does not support layered child windows - preview without fades")

	;crossfade only makes sense with animation; without animation the slides are switched instantly anyway
	Local $bCrossfade = ($b_crossfade = 1 And $b_animate = 1 And Not $b_PreviewNoLayered)
	Logfile("Crossfade active: " & $bCrossfade)
	;the crossfade takes as long as fade out + fade in together (same total time as without crossfade)
	Local $iCrossfadeMs = $i_FadeOutMs + $i_FadeInMs
	If $bCrossfade Then Logfile("Crossfade duration: " & $iCrossfadeMs & " ms")

	;--- displays: one entry per area that shows slides (a monitor, or the preview area)
	If $hwnd = 0 Then
		Logfile("MultiMonitor=" & $i_MultiMonitor & " -> " & (($i_MultiMonitor > 0) ? "all monitors" : "primary monitor only"))
		_SetupDisplays($i_MultiMonitor > 0)
	Else
		;preview: one display = the preview area of the screensaver dialog
		ReDim $g_aDisp[1][$DISP_MAX]
		$g_iDispCount = 1
		$g_aDisp[0][$DISP_X] = 0
		$g_aDisp[0][$DISP_Y] = 0
		$g_aDisp[0][$DISP_W] = $width
		$g_aDisp[0][$DISP_H] = $height
	EndIf
	For $d = 0 To $g_iDispCount - 1
		$g_aDisp[$d][$DISP_WND] = 0
		$g_aDisp[$d][$DISP_WNDTOP] = 0
		$g_aDisp[$d][$DISP_SLIDE] = 0
	Next
	_SetupSizeGroups() ;one set of slide bitmaps per distinct display resolution
	;MultiMonitor: 0 = primary monitor only, 1 = same slide on all monitors, 2 = different slides on the monitors
	Local $bSameSlide = ($hwnd <> 0 Or $i_MultiMonitor < 2 Or $g_iDispCount = 1)
	Logfile("Displays: " & $g_iDispCount & ", resolutions: " & $g_iGroupCount & ", same slide on all displays: " & $bSameSlide)
	;MultiMonitor=3 ("wandering" slide): only ONE monitor shows a slide, with every change the slide moves to the next
	;monitor from left to right ($aWanderOrder, then back to the left one), starting on the primary monitor. With
	;crossfade the old slide fades out WHILE the new one fades in on the next monitor - so no top windows are needed
	;($bCrossfade = False, $bWanderCrossfade = True). With one monitor (or in the preview) it works like MultiMonitor=0.
	;MultiMonitor=4 needs monitors side by side with a common height - otherwise use mode 3 instead (see _MoveLayoutProblem)
	If $hwnd = 0 And $i_MultiMonitor = 4 And $g_iDispCount > 1 Then
		Local $sMoveProblem = _MoveLayoutProblem()
		If $sMoveProblem <> "" Then
			Logfile("Moving slide not possible: " & $sMoveProblem & " - using MultiMonitor=3 (one monitor at a time) instead")
			$i_MultiMonitor = 3
		EndIf
	EndIf
	Local $bWander = ($hwnd = 0 And $i_MultiMonitor = 3 And $g_iDispCount > 1)
	Local $bWanderCrossfade = ($bWander And $bCrossfade)
	Local $aWanderOrder = _WanderOrder(), $iWanderPos = 0, $iWanderDisp = 0, $iWanderNext
	If $bWander Then
		$bCrossfade = False
		;start on the primary monitor (display 0) - While instead of For, because a For loop variable is not reliable after the loop
		While $iWanderPos < $g_iDispCount - 1 And $aWanderOrder[$iWanderPos] <> 0
			$iWanderPos += 1
		WEnd
		Logfile("Wandering slide: one monitor at a time, crossfade between the monitors: " & $bWanderCrossfade)
	EndIf
	;MultiMonitor=4 (moving slide): ONE slide window (size of the primary monitor, display 0) moves slowly ($MOVE_PX_PER_SEC
	;pixels per second) from the left edge of the leftmost monitor to the right edge of the rightmost monitor and back, at
	;the height of the primary monitor; the next slide appears at each turning point. Only the window(s) of display 0
	;are created. Crossfade: the top window does NOT move with the slide - it is placed at the turning point right before
	;the crossfade (the slide stands still there). Moving a layered window only changes its position (no new drawing),
	;the desktop compositor does the rest on the graphics card; the frames are synchronized with the screen refresh
	;(DwmFlush), see _MoveLeg(). NextSpeed is not used in this mode.
	Local $bMove = ($hwnd = 0 And $i_MultiMonitor = 4 And $g_iDispCount > 1)
	Local $iMoveFrom = 0, $iMoveTo = 0, $iMoveY = 0, $iMoveTmp
	If $bMove Then
		$bSameSlide = True
		;horizontal way: from the left edge of the leftmost to the right edge of the rightmost monitor
		;common band: the vertical range that ALL monitors cover (highest top edge .. lowest bottom edge) - the slide is
		;kept inside it, so it is never cut off on a monitor that is lower or vertically offset
		;IMPORTANT - position of the band: the monitor positions come from the arrangement in the Windows display settings
		;(Settings > System > Display), not from the real position on the desk. If monitors of different height are aligned
		;at their TOP edges there (default), the band is at the top of the higher monitors. To let the slide move through
		;the MIDDLE of all monitors, drag the monitors in the display settings so that their centers are at the same
		;height (as they stand on the desk) - this also makes the mouse cursor move between the monitors without a jump.
		;A single window can only have one height, so centering on every monitor in the code would cut off the slide
		;while it crosses from one monitor to the other (considered alternative, not implemented).
		Local $iBandTop = $g_aDisp[0][$DISP_Y], $iBandBottom = $g_aDisp[0][$DISP_Y] + $g_aDisp[0][$DISP_H]
		$iMoveFrom = $g_aDisp[0][$DISP_X]
		$iMoveTo = $g_aDisp[0][$DISP_X] + $g_aDisp[0][$DISP_W]
		For $d = 0 To $g_iDispCount - 1
			If $g_aDisp[$d][$DISP_X] < $iMoveFrom Then $iMoveFrom = $g_aDisp[$d][$DISP_X]
			If $g_aDisp[$d][$DISP_X] + $g_aDisp[$d][$DISP_W] > $iMoveTo Then $iMoveTo = $g_aDisp[$d][$DISP_X] + $g_aDisp[$d][$DISP_W]
			If $g_aDisp[$d][$DISP_Y] > $iBandTop Then $iBandTop = $g_aDisp[$d][$DISP_Y]
			If $g_aDisp[$d][$DISP_Y] + $g_aDisp[$d][$DISP_H] < $iBandBottom Then $iBandBottom = $g_aDisp[$d][$DISP_Y] + $g_aDisp[$d][$DISP_H]
		Next
		;window size: like the primary monitor; if the common band is lower, the window is reduced to the band height
		;(same aspect ratio as the primary monitor) and centered in the band
		Local $iBandH = $iBandBottom - $iBandTop
		Local $iMoveW = $g_aDisp[0][$DISP_W], $iMoveH = $g_aDisp[0][$DISP_H]
		If $iBandH < $iMoveH Then
			$iMoveW = Round($iMoveW * $iBandH / $iMoveH)
			$iMoveH = $iBandH
		EndIf
		$iMoveY = $iBandTop + Floor(($iBandH - $iMoveH) / 2)
		$iMoveTo -= $iMoveW ;left edge of the window at the right end
		;from here on only ONE display is used: the moving window (display 0 with the window size and start position);
		;the slides are rendered once in this size (_SetupSizeGroups again) - the other monitors are only black
		$g_aDisp[0][$DISP_X] = $iMoveFrom
		$g_aDisp[0][$DISP_Y] = $iMoveY
		$g_aDisp[0][$DISP_W] = $iMoveW
		$g_aDisp[0][$DISP_H] = $iMoveH
		$g_iDispCount = 1
		_SetupSizeGroups()
		Logfile("Moving slide: window " & $iMoveW & "x" & $iMoveH & ", common band y " & $iBandTop & " .. " & $iBandBottom & _
				", x " & $iMoveFrom & " <-> " & $iMoveTo & ", y " & $iMoveY & ", crossfade at the turning points: " & $bCrossfade)
	EndIf

	If $hwnd = 0 Then
		;screensaver mode: blank all monitors IMMEDIATELY, before the slides are prepared (this can take a while on
		;slow computers), so the user sees a black screen right away instead of the desktop without mouse cursor
		$h_ScrBackgroundWindow = GUICreate($s_guiname, $CANVAS_WIDTH, $CANVAS_HEIGHT, $CANVAS_X, $CANVAS_Y, $WS_POPUP, $WS_EX_TOOLWINDOW)
		GUISetBkColor(0x000000, $h_ScrBackgroundWindow)
		GUISetState(@SW_SHOW, $h_ScrBackgroundWindow)

		;start input monitoring now as well, so input while the slides are prepared is not ignored
		;(the 1 second grace period starts here) - see _UserInputDetected()
		$h_Main_Timer = TimerInit()
		$b_ScreenSaverMode = True
		$i_LastInputBaseline = _GetLastInputTick()
	EndIf

	;--- prepare the slides: load background, picture and text once per slide, render one bitmap per resolution
	For $counter = 1 To $numberofslides
		;$counter = slide index (1..$numberofslides, used for the bitmaps and the slide order),
		;$iSlideId = folder number of the slide (data\slideN = resources JPG_N-BG, JPG_N, TXT_N, SET_N; 0 = default)
		$iSlideId = $g_aSlideId[$counter]
		Logfile("Preparing slide " & $counter & " of " & $numberofslides & " (folder " & (($iSlideId > 0) ? "slide" & $iSlideId : "default") & ")")
		;settings
		GetSlideSetting($iSlideId)

		;background
		$bgresource = "JPG_" & $iSlideId & "-BG"
		$hBg = _ResourceGetImage($bgresource)
		If @error Or $hBg = 0 Then
			Logfile("Background image " & $bgresource & " not found, loading " & $defaultbgresource & " instead")
			$hBg = _ResourceGetImage($defaultbgresource)
			If @error Or $hBg = 0 Then
				LogFile("Error: the default background " & $defaultbgresource & " does not exist, but it is mandatory")
				Exit
			Else
				Logfile("Default background image " & $defaultbgresource & " loaded successfully")
			EndIf
		Else
			Logfile("Background image " & $bgresource & " loaded successfully")
		EndIf

		;picture
		$picresource = "JPG_" & $iSlideId
		$hPic = _ResourceGetImage($picresource)
		If @error Or $hPic = 0 Then
			Logfile("Picture " & $picresource & " not found, loading instead: " & $defaultpicresource)
			$hPic = _ResourceGetImage($defaultpicresource)
			If @error Or $hPic = 0 Then
				LogFile("The default picture " & $defaultpicresource & " does not exist, so no picture is used")
				$hPic = 0
			Else
				Logfile("Default picture loaded: " & $defaultpicresource)
			EndIf
		Else
			Logfile("loaded picture: " & $picresource)
		EndIf

		;headline and text
		$txtresource = "TXT_" & $iSlideId
		$text = _GetResourceText($txtresource)
		If @error Or $text = "" Then
			Logfile("Text resource " & $txtresource & " not found or empty, loading the default text instead: " & $defaulttxtresource)
			$text = _GetResourceText($defaulttxtresource)
			If @error Or $text = "" Then
				Logfile("The default text " & $defaulttxtresource & " was not found or is empty")
			Else
				LogFile("Default text loaded: " & $defaulttxtresource)
			EndIf
		EndIf
		$aLines = 0
		If $text <> "" Then
			;works for CRLF (Windows) and LF (Unix) line endings: remove all CR, then split at LF
			;(no "Not @error" check: StringSplit sets @error if there is no line break at all, which would wrongly skip
			;a lines.txt that only contains a single line)
			$aLines = StringSplit(StringStripCR($text), @LF)
			For $linecounter = 1 To $aLines[0]
				Logfile("Line" & $linecounter & ": " & $aLines[$linecounter])
			Next
		Else
			Logfile("No text file found for slide " & $counter & " (folder number " & $iSlideId & ") or file is empty")
		EndIf

		;render the slide once per display resolution
		For $g = 0 To $g_iGroupCount - 1
			$g_aSlideBmp[$g][$counter] = _RenderSlide($hBg, $hPic, $aLines, $g_aGroupSize[$g][0], $g_aGroupSize[$g][1])
		Next
		;images from _ResourceGetImage() are GDI+ bitmaps - dispose them as soon as the slide is rendered
		_GDIPlus_ImageDispose($hBg)
		If $hPic <> 0 Then _GDIPlus_ImageDispose($hPic)

		;user input while the slides are prepared: stop at once, free what was prepared so far and close the black screen
		If $b_ScreenSaverMode And _UserInputDetected() Then
			Logfile("User input detected while preparing the slides, closing screensaver")
			_DeleteSlideBitmaps($counter)
			GUIDelete($h_ScrBackgroundWindow)
			$h_ScrBackgroundWindow = 0
			Return
		EndIf
	Next

	;--- windows: one slide window per display (+ one on top of it for the crossfade)
	If $hwnd = 0 Then
		Logfile("ScreenSaverMode")
		;the black background window was already created before preparing the slides
		For $d = 0 To $g_iDispCount - 1
			;moving slide (MultiMonitor=4): only the window of display 0, it starts at the left end of the way
			If $bMove And $d > 0 Then ContinueLoop
			$g_aDisp[$d][$DISP_WND] = GUICreate($s_guiname, $g_aDisp[$d][$DISP_W], $g_aDisp[$d][$DISP_H], _
					$bMove ? $iMoveFrom : $g_aDisp[$d][$DISP_X], $bMove ? $iMoveY : $g_aDisp[$d][$DISP_Y], _
					$WS_POPUP, BitOR($WS_EX_LAYERED, $WS_EX_TOPMOST, $WS_EX_TOOLWINDOW))
			;crossfade: second layered window on top, the new slide is faded in there over the old one
			If $bCrossfade Then $g_aDisp[$d][$DISP_WNDTOP] = GUICreate($s_guiname, $g_aDisp[$d][$DISP_W], $g_aDisp[$d][$DISP_H], _
					$bMove ? $iMoveFrom : $g_aDisp[$d][$DISP_X], $bMove ? $iMoveY : $g_aDisp[$d][$DISP_Y], $WS_POPUP, _
					BitOR($WS_EX_LAYERED, $WS_EX_TOPMOST, $WS_EX_TOOLWINDOW))
		Next

		Opt("GuiOnEventMode", 1)
		HotKeySet("{ESC}", "CloseScreenSaver")
		HotKeySet("{SPACE}", "CloseScreenSaver")
		HotKeySet("{ENTER}", "CloseScreenSaver")
		For $d = 0 To $g_iDispCount - 1
			If $g_aDisp[$d][$DISP_WND] = 0 Then ContinueLoop ;moving slide: no window on the other displays
			;moving slide: NO mouse move event - when the window moves under the (unmoved) mouse cursor, Windows sends
			;mouse move messages, which would end the screensaver; real mouse moves are detected by _CheckUserInput()
			If Not $bMove Then GUISetOnEvent($GUI_EVENT_MOUSEMOVE, "CloseScreenSaver", $g_aDisp[$d][$DISP_WND])
			GUISetOnEvent($GUI_EVENT_PRIMARYDOWN, "CloseScreenSaver", $g_aDisp[$d][$DISP_WND])
			If $bCrossfade Then
				If Not $bMove Then GUISetOnEvent($GUI_EVENT_MOUSEMOVE, "CloseScreenSaver", $g_aDisp[$d][$DISP_WNDTOP])
				GUISetOnEvent($GUI_EVENT_PRIMARYDOWN, "CloseScreenSaver", $g_aDisp[$d][$DISP_WNDTOP])
			EndIf
		Next
		;$h_Main_Timer, $b_ScreenSaverMode and $i_LastInputBaseline were already set before preparing the slides
	Else
		Logfile("PreviewMode")
		$parent_PID = _ProcessParent(@AutoItPID)
		Logfile("Autoit $parent_PID: " & $parent_PID)
		If $b_PreviewNoLayered Then
			;Windows 7 and older: normal child window with a picture control, see _ShowSlideStatic()
			$g_aDisp[0][$DISP_WND] = GUICreate($s_guiname, $width, $height, 0, 0, $WS_CHILD, 0, $hwnd)
			_WinAPI_SetParent($g_aDisp[0][$DISP_WND], $hwnd)
			$id_PreviewPic = GUICtrlCreatePic("", 0, 0, $width, $height)
		Else
			;Windows 8 and newer: layered POPUP window that is attached to the preview area with SetParent - ON PURPOSE:
			;according to the documentation of SetParent the clean way would be a real child window (WS_CHILD +
			;WS_EX_LAYERED, possible since Windows 8 if the manifest declares Windows 8 compatibility). This was tested and
			;reverted: with a real child window the Windows screensaver dialog became very slow - every click (settings,
			;preview) and every change in the screensaver dropdown list had a noticeable delay. Probable reason: Windows
			;couples the input queues of a parent and a child window of DIFFERENT processes, so the dialog has to wait for
			;this process on every input, and this process mostly sleeps (Sleep(100) in the main loop, Sleep(10) in fades).
			;The popup + SetParent combination works without delays and has not shown any visible side effects.
			;DO NOT change to WS_CHILD without testing the responsiveness of the screensaver dialog.
			$g_aDisp[0][$DISP_WND] = GUICreate($s_guiname, $width, $height, 0, 0, $WS_POPUP, BitOR($WS_EX_LAYERED, $WS_EX_TOPMOST), $hwnd)
			_WinAPI_SetParent($g_aDisp[0][$DISP_WND], $hwnd)
		EndIf
		If $bCrossfade Then
			;top window for the crossfade - popup + SetParent for the same reason as above
			$g_aDisp[0][$DISP_WNDTOP] = GUICreate($s_guiname, $width, $height, 0, 0, $WS_POPUP, BitOR($WS_EX_LAYERED, $WS_EX_TOPMOST), $hwnd)
			_WinAPI_SetParent($g_aDisp[0][$DISP_WNDTOP], $hwnd)
		EndIf
	EndIf

	For $d = 0 To $g_iDispCount - 1
		If $g_aDisp[$d][$DISP_WND] <> 0 Then GUISetState(@SW_SHOW, $g_aDisp[$d][$DISP_WND])
	Next
	If $bCrossfade Then
		;start fully transparent, the top windows only become visible during a crossfade
		For $d = 0 To $g_iDispCount - 1
			$g_aDisp[$d][$DISP_SLIDE] = 1 ;any slide - only needed to initialize the (invisible) top window
		Next
		_FadeAll(True, 3, 0)
		For $d = 0 To $g_iDispCount - 1
			If $g_aDisp[$d][$DISP_WNDTOP] = 0 Then ContinueLoop ;moving slide: only display 0 has windows
			GUISetState(@SW_SHOWNOACTIVATE, $g_aDisp[$d][$DISP_WNDTOP])
			;GUISetState(@SW_SHOW) above activates the lower window and thereby moves it to the front of the z-order,
			;so the top window would end up BEHIND it and the crossfade would be invisible.
			;Explicitly place the lower window directly behind its top window (SetWindowPos inserts a window AFTER = below
			;hWndInsertAfter); 0x13 = SWP_NOSIZE (0x01) + SWP_NOMOVE (0x02) + SWP_NOACTIVATE (0x10)
			DllCall("user32.dll", "bool", "SetWindowPos", "hwnd", $g_aDisp[$d][$DISP_WND], "hwnd", $g_aDisp[$d][$DISP_WNDTOP], _
					"int", 0, "int", 0, "int", 0, "int", 0, "uint", 0x13)
		Next
		Logfile("Z-order for crossfade set (top windows in front of the lower windows)")
	EndIf

	;--- first slide(s): choose them and fade them in on all displays (MultiMonitor=3: only on the primary monitor)
	If $bWander Then
		If $randomslide = 1 Then _ResetShownSlides() ;ScreenSaver() can be called several times - always start a new round
		$iWanderDisp = $aWanderOrder[$iWanderPos]
		$g_aDisp[$iWanderDisp][$DISP_SLIDE] = _WanderNextSlide(0)
		_LogSlides("Fading in")
		_FadeAll(False, ($b_animate = 1) ? 1 : 2, $i_FadeInMs, $iWanderDisp)
	Else
		_AssignNextSlides(True, $bSameSlide)
		_LogSlides("Fading in")
		_FadeAll(False, ($b_animate = 1) ? 1 : 2, $i_FadeInMs)
	EndIf

	;--- main loop: runs until the slide windows are closed (user input) or the preview ends
	;short sleep intervals so that keyboard/mouse input is detected quickly,
	;the time until the next slide is measured with a timer instead of counting sleeps
	Local $hSlideTimer = TimerInit()
	Local $hPreviewCheckTimer = TimerInit()
	While _SlideWindowsExist()
		If $bMove Then
			;moving slide: one way across the monitors, then the next slide at the turning point
			If Not _MoveLeg($g_aDisp[0][$DISP_WND], $iMoveFrom, $iMoveTo, $iMoveY) Then ExitLoop
			$iMoveTmp = $iMoveFrom
			$iMoveFrom = $iMoveTo
			$iMoveTo = $iMoveTmp
			If $bCrossfade Then
				;put the (transparent) top window exactly over the slide at the turning point, then crossfade as usual
				DllCall("user32.dll", "bool", "SetWindowPos", "hwnd", $g_aDisp[0][$DISP_WNDTOP], "hwnd", 0, "int", $iMoveFrom, _
						"int", $iMoveY, "int", 0, "int", 0, "uint", 0x15)
				_AssignNextSlides(False, True)
				_LogSlides("Crossfading to")
				_FadeAll(True, 1, $iCrossfadeMs)
				_FadeAll(False, 2, 0)
				_FadeAll(True, 3, 0)
			Else
				_LogSlides("Fading out")
				_FadeAll(False, ($b_animate = 1) ? 0 : 2, $i_FadeOutMs)
				If Not _SlideWindowsExist() Then ExitLoop
				_AssignNextSlides(False, True)
				_LogSlides("Fading in")
				_FadeAll(False, ($b_animate = 1) ? 1 : 2, $i_FadeInMs)
			EndIf
			ContinueLoop
		EndIf
		If TimerDiff($hSlideTimer) < $i_NextSpeed * 1000 Then
			Sleep(100)
			If $b_ScreenSaverMode Then _CheckUserInput()
		ElseIf $bWander Then
			;MultiMonitor=3: the next slide appears on the next monitor, the current monitor becomes black
			$iWanderPos = Mod($iWanderPos + 1, $g_iDispCount)
			$iWanderNext = $aWanderOrder[$iWanderPos]
			$g_aDisp[$iWanderNext][$DISP_SLIDE] = _WanderNextSlide($g_aDisp[$iWanderDisp][$DISP_SLIDE])
			Logfile("Slide moves from display " & $iWanderDisp + 1 & " (slide " & $g_aDisp[$iWanderDisp][$DISP_SLIDE] & ") to display " & _
					$iWanderNext + 1 & " (slide " & $g_aDisp[$iWanderNext][$DISP_SLIDE] & ")")
			If $bWanderCrossfade Then
				;fade in on the next monitor and fade out on the current one at the same time
				_FadeAll(False, 1, $iCrossfadeMs, $iWanderNext, $iWanderDisp)
			ElseIf $b_animate = 1 Then
				;first fade out on the current monitor, then fade in on the next one
				_FadeAll(False, 0, $i_FadeOutMs, $iWanderDisp)
				_FadeAll(False, 1, $i_FadeInMs, $iWanderNext)
			Else
				;no animation: show the new slide and hide the old one instantly
				_FadeAll(False, 2, 0, $iWanderNext, $iWanderDisp)
			EndIf
			$g_aDisp[$iWanderDisp][$DISP_SLIDE] = 0 ;the old monitor is transparent (black) now
			$iWanderDisp = $iWanderNext
			$hSlideTimer = TimerInit() ;the display time of the new slide starts after the transition
		Else
			If Not $bCrossfade Then
				_LogSlides("Fading out")
				_FadeAll(False, ($b_animate = 1) ? 0 : 2, $i_FadeOutMs)
			EndIf
			_AssignNextSlides(False, $bSameSlide)
			If $bCrossfade Then
				;crossfade: the old slides stay fully visible in the lower windows,
				;the new slides are faded in above them in the top windows
				_LogSlides("Crossfading to")
				_FadeAll(True, 1, $iCrossfadeMs)
				;now both windows show the new slide: copy it into the lower windows and make the top windows
				;transparent again - both images are identical, so this swap is invisible
				_FadeAll(False, 2, 0)
				_FadeAll(True, 3, 0)
			Else
				_LogSlides("Fading in")
				_FadeAll(False, ($b_animate = 1) ? 1 : 2, $i_FadeInMs)
			EndIf
			$hSlideTimer = TimerInit() ;the display time of the new slides starts after the transition
		EndIf
		If $hwnd <> 0 And TimerDiff($hPreviewCheckTimer) >= 1000 Then ;preview mode - check once per second (process snapshot is expensive)
			$hPreviewCheckTimer = TimerInit()
			;the preview host window is gone (dialog closed) - nothing left to draw into
			If Not WinExists($hwnd) Then
				Logfile("Preview ended because the preview window no longer exists")
				ExitLoop
			EndIf
			;another screensaver was selected - a second child process of the dialog is running
			If $parent_PID And _ProcessChildCount($parent_PID) > 1 Then
				Logfile("Preview ended because another screensaver was selected")
				ExitLoop
			EndIf
		EndIf
	WEnd

	;Cleanup - no stale handles
	_DeleteSlideBitmaps($numberofslides)

	If $hwnd = 0 Then
		Opt("GuiOnEventMode", 0)
		HotKeySet("{ESC}")
		HotKeySet("{SPACE}")
		HotKeySet("{ENTER}")
		Logfile("Screensaver end")
	Else
		Logfile("Preview end")
	EndIf
EndFunc   ;==>ScreenSaver

;===============================================================================================================================
; DISPLAYS, SLIDE PREPARATION AND SLIDE ORDER
;===============================================================================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: _SetupDisplays
; Description ...: Fills $g_aDisp with the monitors that show slides (real pixels thanks to DPI awareness).
;                  The primary monitor is always the first entry.
; Parameters ....: $bAllMonitors - True: all monitors, False: primary monitor only
; ===============================================================================================================================
Func _SetupDisplays($bAllMonitors)
	Local $iPass, $i, $aInfo, $bPrimary, $tRect
	$g_iDispCount = 0
	Local $aMon = _WinAPI_EnumDisplayMonitors()
	If @error Or Not IsArray($aMon) Or UBound($aMon, 0) <> 2 Or $aMon[0][0] < 1 Then
		Logfile("Monitors could not be enumerated, using the primary monitor only")
		ReDim $g_aDisp[1][$DISP_MAX]
		$g_aDisp[0][$DISP_X] = 0
		$g_aDisp[0][$DISP_Y] = 0
		$g_aDisp[0][$DISP_W] = @DesktopWidth
		$g_aDisp[0][$DISP_H] = @DesktopHeight
		$g_iDispCount = 1
		Return
	EndIf

	ReDim $g_aDisp[$aMon[0][0]][$DISP_MAX]
	For $iPass = 1 To 2 ;pass 1: primary monitor, pass 2: all other monitors
		If $iPass = 2 And Not $bAllMonitors Then ExitLoop
		For $i = 1 To $aMon[0][0]
			$aInfo = _WinAPI_GetMonitorInfo($aMon[$i][0])
			$bPrimary = (IsArray($aInfo) And $aInfo[2] <> 0)
			If ($iPass = 1) <> $bPrimary Then ContinueLoop
			$tRect = $aMon[$i][1]
			$g_aDisp[$g_iDispCount][$DISP_X] = DllStructGetData($tRect, "Left")
			$g_aDisp[$g_iDispCount][$DISP_Y] = DllStructGetData($tRect, "Top")
			$g_aDisp[$g_iDispCount][$DISP_W] = DllStructGetData($tRect, "Right") - DllStructGetData($tRect, "Left")
			$g_aDisp[$g_iDispCount][$DISP_H] = DllStructGetData($tRect, "Bottom") - DllStructGetData($tRect, "Top")
			Logfile("Monitor " & $g_iDispCount + 1 & ($bPrimary ? " (primary)" : "") & ": " & $g_aDisp[$g_iDispCount][$DISP_W] & "x" & _
					$g_aDisp[$g_iDispCount][$DISP_H] & " at " & $g_aDisp[$g_iDispCount][$DISP_X] & "/" & $g_aDisp[$g_iDispCount][$DISP_Y])
			$g_iDispCount += 1
		Next
	Next

	If $g_iDispCount = 0 Then ;no monitor reported as primary - use the first one
		$tRect = $aMon[1][1]
		$g_aDisp[0][$DISP_X] = DllStructGetData($tRect, "Left")
		$g_aDisp[0][$DISP_Y] = DllStructGetData($tRect, "Top")
		$g_aDisp[0][$DISP_W] = DllStructGetData($tRect, "Right") - DllStructGetData($tRect, "Left")
		$g_aDisp[0][$DISP_H] = DllStructGetData($tRect, "Bottom") - DllStructGetData($tRect, "Top")
		$g_iDispCount = 1
		Logfile("No primary monitor reported, using monitor 1")
	EndIf
EndFunc   ;==>_SetupDisplays

; #FUNCTION# ====================================================================================================================
; Name...........: _SetupSizeGroups
; Description ...: Groups the displays by resolution - the slides are rendered once per distinct resolution
;                  (e.g. two Full HD monitors share one set of slide bitmaps)
; ===============================================================================================================================
Func _SetupSizeGroups()
	Local $d, $g, $s, $iFound
	$g_iGroupCount = 0
	ReDim $g_aGroupSize[$g_iDispCount][2]
	For $d = 0 To $g_iDispCount - 1
		$iFound = -1
		For $g = 0 To $g_iGroupCount - 1
			If $g_aGroupSize[$g][0] = $g_aDisp[$d][$DISP_W] And $g_aGroupSize[$g][1] = $g_aDisp[$d][$DISP_H] Then
				$iFound = $g
				ExitLoop
			EndIf
		Next
		If $iFound = -1 Then
			$iFound = $g_iGroupCount
			$g_aGroupSize[$iFound][0] = $g_aDisp[$d][$DISP_W]
			$g_aGroupSize[$iFound][1] = $g_aDisp[$d][$DISP_H]
			$g_iGroupCount += 1
		EndIf
		$g_aDisp[$d][$DISP_GROUP] = $iFound
	Next
	ReDim $g_aSlideBmp[$g_iGroupCount][$numberofslides + 1]
	For $g = 0 To $g_iGroupCount - 1
		For $s = 0 To $numberofslides
			$g_aSlideBmp[$g][$s] = 0
		Next
	Next
EndFunc   ;==>_SetupSizeGroups

; #FUNCTION# ====================================================================================================================
; Name...........: _RenderSlide
; Description ...: Renders one slide directly in the given resolution and returns it as GDI bitmap (HBITMAP).
;                  Stretch=0: the 1920x1080 design canvas is scaled uniformly and centered, the remaining area gets the BorderColor.
;                  Stretch=1: the canvas is stretched to the whole resolution (different scale factors for x and y).
;                  Uses the slide settings loaded by GetSlideSetting().
; Parameters ....: $hBg    - background image (GDI+)
;                  $hPic   - picture (GDI+), 0 = no picture
;                  $aLines - lines of lines.txt (StringSplit array), 0 = no text
;                  $iW, $iH - resolution of the slide
; ===============================================================================================================================
Func _RenderSlide($hBg, $hPic, $aLines, $iW, $iH)
	;scale the design canvas uniformly so that it fits completely, and center it
	Local $fScale = $iW / $DESIGN_WIDTH
	If $iH / $DESIGN_HEIGHT < $fScale Then $fScale = $iH / $DESIGN_HEIGHT
	Local $iContentW = Round($DESIGN_WIDTH * $fScale)
	Local $iContentH = Round($DESIGN_HEIGHT * $fScale)
	Local $iOffX = Floor(($iW - $iContentW) / 2)
	Local $iOffY = Floor(($iH - $iContentH) / 2)
	;Stretch=1 and the aspect ratio differs from 16:9: the slide fills the whole resolution. Everything is drawn with the
	;VERTICAL scale factor (font sizes, positions, picture), and a world transform of the graphics stretches the x axis
	;by $fStretchX = horizontal / vertical scale - so texts and pictures are stretched exactly like the background, and
	;the texts are still drawn in the target resolution (sharp)
	Local $fStretchX = 1
	If $b_stretch = 1 And $iW * $DESIGN_HEIGHT <> $iH * $DESIGN_WIDTH Then
		$fScale = $iH / $DESIGN_HEIGHT
		$fStretchX = ($iW / $DESIGN_WIDTH) / $fScale
		$iContentW = $iW
		$iContentH = $iH
		$iOffX = 0
		$iOffY = 0
	EndIf
	Logfile("Rendering " & $iW & "x" & $iH & ", slide scale " & Round($fScale, 3) & ", slide area " & $iContentW & "x" & $iContentH & _
			" at " & $iOffX & "/" & $iOffY & (($fStretchX <> 1) ? ", stretched horizontally by " & Round($fStretchX, 3) : ""))

	;create the slide: border color, then the background scaled into the slide area
	Local $hSlide = _GDIPlus_BitmapCreateFromScan0($iW, $iH)
	Local $hGraphics = _GDIPlus_ImageGetGraphicsContext($hSlide)
	_GDIPlus_GraphicsSetInterpolationMode($hGraphics, 7) ;7 = HighQualityBicubic - best quality for scaled images
	_GDIPlus_GraphicsSetPixelOffsetMode($hGraphics, 4) ;4 = HighQuality - no half pixel offset at the image edges
	;always grayscale antialiasing for text, independent of the Windows font smoothing setting (ClearType would
	;burn colored subpixel edges into the slide image)
	_GDIPlus_GraphicsSetTextRenderingHint($hGraphics, 4) ;4 = TextRenderingHintAntiAlias
	_GDIPlus_GraphicsClear($hGraphics, $i_BorderColor)
	_GDIPlus_GraphicsDrawImageRect($hGraphics, $hBg, $iOffX, $iOffY, $iContentW, $iContentH)
	;Stretch: from here on all x coordinates (picture and texts) are multiplied by $fStretchX
	If $fStretchX <> 1 Then _GDIPlus_GraphicsScaleTransform($hGraphics, $fStretchX, 1)

	;font sizes in settings.ini are points; originally the text was drawn directly onto the background image, so the
	;pixel size depended on the DPI stored in the background jpg (pixels = points * dpi / 72) - keep exactly that size
	Local $fBgDpi = _GDIPlus_ImageGetHorizontalResolution($hBg)
	If $fBgDpi <= 0 Then $fBgDpi = 96
	Local $fFontScale = $fBgDpi / 72 * $fScale

	;picture: fit it into the frame maxpicturewidth x maxpictureheight while keeping its aspect ratio - the SMALLER of the
	;two scale factors is the one that fits in both directions (small pictures are enlarged to the frame size)
	If $hPic <> 0 Then
		Local $iImageWidth = _GDIPlus_ImageGetWidth($hPic)
		Local $iImageHeight = _GDIPlus_ImageGetHeight($hPic)
		Local $fFit = $maxpicturewidth / $iImageWidth
		If $maxpictureheight / $iImageHeight < $fFit Then $fFit = $maxpictureheight / $iImageHeight
		Local $iNewImageWidth = Round($iImageWidth * $fFit)
		Local $iNewImageHeight = Round($iImageHeight * $fFit)
		;position around picturecenterx/y (design coordinates)
		Local $picturex = Round($picturecenterx - $iNewImageWidth / 2)
		Local $picturey = Round($picturecentery - $iNewImageHeight / 2)
		Logfile("Picture original " & $iImageWidth & "x" & $iImageHeight & ", frame " & $maxpicturewidth & "x" & $maxpictureheight & _
				", new size " & $iNewImageWidth & "x" & $iNewImageHeight & " at " & $picturex & "/" & $picturey & " (design coordinates)")
		;draw the ORIGINAL picture directly in the target resolution, so no detail is lost
		_GDIPlus_GraphicsDrawImageRect($hGraphics, $hPic, $iOffX + $picturex * $fScale, $iOffY + $picturey * $fScale, _
				$iNewImageWidth * $fScale, $iNewImageHeight * $fScale)
	EndIf

	;text in the target resolution: positions = design coordinates * scale + offset, font size in pixels = points * $fFontScale
	;line 1 and 2 = headline, line 3 and following = text (line 3 is drawn exactly at textposy)
	If IsArray($aLines) Then
		For $i = 1 To $aLines[0]
			Switch $i
				Case 1
					_DrawLine($hGraphics, $aLines[$i], $iOffX + $headlineposx * $fScale, $iOffY + $headlineposy * $fScale, _
							$headlinefont, $headlinesize * $fFontScale, $headlinestyle, $headlinecolor)
				Case 2
					_DrawLine($hGraphics, $aLines[$i], $iOffX + $headlineposx * $fScale, $iOffY + ($headlineposy + $headlinespace) * $fScale, _
							$headlinefont, $headlinesize * $fFontScale, $headlinestyle, $headlinecolor)
				Case Else
					_DrawLine($hGraphics, $aLines[$i], $iOffX + $textposx * $fScale, $iOffY + ($textposy + ($i - 3) * $textspace) * $fScale, _
							$textfont, $textsize * $fFontScale, $textstyle, $textcolor)
			EndSwitch
		Next
	EndIf

	_GDIPlus_GraphicsDispose($hGraphics)
	;_GDIPlus_ImageSaveToFile($hSlide, @ScriptDir & "\slide_" & $iW & "x" & $iH & "_" & @MSEC & ".png")
	;convert it ONCE into a GDI bitmap (HBITMAP), which is what the layered window needs (no conversion per fade)
	Local $hHBitmap = _GDIPlus_BitmapCreateHBITMAPFromBitmap($hSlide)
	_GDIPlus_BitmapDispose($hSlide)
	Return $hHBitmap
EndFunc   ;==>_RenderSlide

; #FUNCTION# ====================================================================================================================
; Name...........: _DeleteSlideBitmaps
; Description ...: Deletes the slide bitmaps 1..$iLast of all resolutions
; ===============================================================================================================================
Func _DeleteSlideBitmaps($iLast)
	Local $g, $s
	For $g = 0 To UBound($g_aSlideBmp, 1) - 1
		For $s = 1 To $iLast
			If $g_aSlideBmp[$g][$s] Then _WinAPI_DeleteObject($g_aSlideBmp[$g][$s])
			$g_aSlideBmp[$g][$s] = 0
		Next
	Next
EndFunc   ;==>_DeleteSlideBitmaps

; #FUNCTION# ====================================================================================================================
; Name...........: _SlideBitmap
; Description ...: Returns the bitmap of the slide currently assigned to display $d (in the resolution of that display)
; ===============================================================================================================================
Func _SlideBitmap($d)
	Local $iSlide = $g_aDisp[$d][$DISP_SLIDE]
	If $iSlide < 1 Or $iSlide > $numberofslides Then Return 0
	Return $g_aSlideBmp[$g_aDisp[$d][$DISP_GROUP]][$iSlide]
EndFunc   ;==>_SlideBitmap

; #FUNCTION# ====================================================================================================================
; Name...........: _SlideWindowsExist
; Description ...: True as long as the slide window of the first display exists (all slide windows are closed together)
; ===============================================================================================================================
Func _SlideWindowsExist()
	If $g_iDispCount < 1 Or $g_aDisp[0][$DISP_WND] = 0 Then Return False
	Return WinExists($g_aDisp[0][$DISP_WND]) = 1
EndFunc   ;==>_SlideWindowsExist

; #FUNCTION# ====================================================================================================================
; Name...........: _AssignNextSlides
; Description ...: Sets the next slide for every display ($g_aDisp[..][$DISP_SLIDE])
; Parameters ....: $bStart     - True: first slides after start
;                  $bSameSlide - True: all displays show the same slide, False: every display shows another slide
;                  sequential order: same slide -> 1, 2, 3, ...; different slides -> display 1 starts with slide 1,
;                  display 2 with slide 2, ... and every display moves on by one slide per change
;                  random order: see _NextRandomSlide(); with different slides, no slide is shown on two displays at once
;                  (if there are enough slides) and no display shows the same slide twice in a row
; ===============================================================================================================================
Func _AssignNextSlides($bStart, $bSameSlide)
	Local $d, $s, $sCurrent = "", $sPicked = ""

	If $bStart And $randomslide = 1 Then _ResetShownSlides() ;ScreenSaver() can be called several times - always start a new round
	If Not $bStart Then
		For $d = 0 To $g_iDispCount - 1
			$sCurrent &= "|" & $g_aDisp[$d][$DISP_SLIDE] & "|"
		Next
	EndIf

	If $bSameSlide Then
		If $randomslide = 1 Then
			$s = _NextRandomSlide("", $sCurrent)
		Else
			$s = $bStart ? 1 : Mod($g_aDisp[0][$DISP_SLIDE], $numberofslides) + 1
		EndIf
		For $d = 0 To $g_iDispCount - 1
			$g_aDisp[$d][$DISP_SLIDE] = $s
		Next
		Return
	EndIf

	;different slides on the displays
	Local $aNew[$g_iDispCount]
	For $d = 0 To $g_iDispCount - 1
		If $randomslide = 1 Then
			$aNew[$d] = _NextRandomSlide($sPicked, $sCurrent)
			$sPicked &= "|" & $aNew[$d] & "|"
		Else
			$aNew[$d] = $bStart ? Mod($d, $numberofslides) + 1 : Mod($g_aDisp[$d][$DISP_SLIDE], $numberofslides) + 1
		EndIf
	Next
	For $d = 0 To $g_iDispCount - 1
		$g_aDisp[$d][$DISP_SLIDE] = $aNew[$d]
	Next
EndFunc   ;==>_AssignNextSlides

; #FUNCTION# ====================================================================================================================
; Name...........: _LogSlides
; Description ...: Writes the slide of every display to the log, e.g. "Fading in - display 1: slide 5, display 2: slide 2"
; ===============================================================================================================================
Func _LogSlides($sAction)
	Local $d, $sText = ""
	For $d = 0 To $g_iDispCount - 1
		$sText &= ($d > 0 ? ", " : "") & "display " & $d + 1 & ": slide " & $g_aDisp[$d][$DISP_SLIDE]
	Next
	Logfile($sAction & " - " & $sText)
EndFunc   ;==>_LogSlides

;===============================================================================================================================
; DRAWING
;===============================================================================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: _DrawLine
; Description ...: Draws one line of text onto a GDI+ graphics context
; Parameters ....: $hGraphic - GDI+ graphics context
;                  $sText    - text to draw
;                  $fX, $fY  - top left corner of the text
;                  $sFont    - font family name
;                  $fSize    - font size in PIXELS (already scaled to the screen resolution by the caller)
;                  $iStyle   - font style (0 = regular, 1 = bold, 2 = italic, ...)
;                  $iColor   - ARGB color (0xAARRGGBB)
; ===============================================================================================================================
Func _DrawLine($hGraphic, $sText, $fX, $fY, $sFont, $fSize, $iStyle, $iColor)
	Local $hBrush = _GDIPlus_BrushCreateSolid($iColor)
	Local $hFormat = _GDIPlus_StringFormatCreate()
	Local $hFamily = _GDIPlus_FontFamilyCreate($sFont)
	If $hFamily = 0 Then
		;font not installed on this machine - fall back to a font that exists on every Windows system
		Logfile("Font '" & $sFont & "' not found, using Arial instead")
		$hFamily = _GDIPlus_FontFamilyCreate("Arial")
	EndIf
	Local $hFont = _GDIPlus_FontCreate($hFamily, $fSize, $iStyle, 2) ;2 = UnitPixel
	Local $tLayout = _GDIPlus_RectFCreate($fX, $fY, 0, 0) ;position
	Local $aInfo = _GDIPlus_GraphicsMeasureString($hGraphic, $sText, $hFont, $tLayout, $hFormat)
	If IsArray($aInfo) Then
		_GDIPlus_GraphicsDrawStringEx($hGraphic, $sText, $hFont, $aInfo[0], $hFormat, $hBrush)
	Else
		Logfile("Error: text could not be measured, skipping line: " & $sText)
	EndIf
	If $hFont <> 0 Then _GDIPlus_FontDispose($hFont)
	If $hFamily <> 0 Then _GDIPlus_FontFamilyDispose($hFamily)
	_GDIPlus_StringFormatDispose($hFormat)
	_GDIPlus_BrushDispose($hBrush)
EndFunc   ;==>_DrawLine

;===============================================================================================================================
; ENDING THE SCREENSAVER / USER INPUT
;===============================================================================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: CloseScreenSaver
; Description ...: Closes all slide windows and the black background window, which ends the main loop of ScreenSaver().
;                  Called by any user input (_CheckUserInput, hotkeys, mouse events). Ignored during the first second after the
;                  start, so input from just before the start (or the mouse event caused by the window appearing under the cursor)
;                  does not end the screensaver at once.
; ===============================================================================================================================
Func CloseScreenSaver()
	Logfile("Starting CloseScreenSaver")
	If TimerDiff($h_Main_Timer) >= 1000 Then
		Local $d
		For $d = 0 To $g_iDispCount - 1
			If $g_aDisp[$d][$DISP_WNDTOP] <> 0 Then GUIDelete($g_aDisp[$d][$DISP_WNDTOP])
			If $g_aDisp[$d][$DISP_WND] <> 0 Then GUIDelete($g_aDisp[$d][$DISP_WND])
		Next
		GUIDelete($h_ScrBackgroundWindow)
	Else
		Logfile("Screensaver not closed because it has just started and 1000 ms have not passed yet")
	EndIf
EndFunc   ;==>CloseScreenSaver

; #FUNCTION# ====================================================================================================================
; Name...........: _MoveLayoutProblem
; Description ...: MultiMonitor=4: checks whether the monitor layout fits a horizontally moving slide. Not suitable are
;                  - monitors that are not side by side (e.g. one above the other): their horizontal ranges overlap
;                  - too little common height: the band that all monitors cover is lower than half the primary monitor
;                    (strong vertical offset or very different heights)
;                  - very different resolutions: the highest monitor has more than 1.5 times the pixels in height of the
;                    lowest one (e.g. 4K next to Full HD) - one window has the same size in pixels everywhere, so the
;                    slide would look much smaller on one monitor
; Return values .: "" - suitable, otherwise the reason (for the log); ScreenSaver() then uses MultiMonitor=3
; ===============================================================================================================================
Func _MoveLayoutProblem()
	Local $aOrder = _WanderOrder(), $i, $a, $b
	Local $iTop = $g_aDisp[0][$DISP_Y], $iBottom = $g_aDisp[0][$DISP_Y] + $g_aDisp[0][$DISP_H]
	Local $iMinH = $g_aDisp[0][$DISP_H], $iMaxH = $g_aDisp[0][$DISP_H]
	For $i = 0 To $g_iDispCount - 1
		If $g_aDisp[$i][$DISP_Y] > $iTop Then $iTop = $g_aDisp[$i][$DISP_Y]
		If $g_aDisp[$i][$DISP_Y] + $g_aDisp[$i][$DISP_H] < $iBottom Then $iBottom = $g_aDisp[$i][$DISP_Y] + $g_aDisp[$i][$DISP_H]
		If $g_aDisp[$i][$DISP_H] < $iMinH Then $iMinH = $g_aDisp[$i][$DISP_H]
		If $g_aDisp[$i][$DISP_H] > $iMaxH Then $iMaxH = $g_aDisp[$i][$DISP_H]
	Next
	;side by side: in the order from left to right every monitor starts at or behind the right edge of the previous one
	For $i = 0 To $g_iDispCount - 2
		$a = $aOrder[$i]
		$b = $aOrder[$i + 1]
		If $g_aDisp[$b][$DISP_X] < $g_aDisp[$a][$DISP_X] + $g_aDisp[$a][$DISP_W] Then Return "the monitors are not side by side"
	Next
	If $iBottom - $iTop < $g_aDisp[0][$DISP_H] / 2 Then Return "the monitors have too little common height (" & ($iBottom - $iTop) & " px)"
	If $iMaxH > $iMinH * 1.5 Then Return "the resolutions of the monitors are very different (height " & $iMinH & " / " & $iMaxH & " px)"
	Return ""
EndFunc   ;==>_MoveLayoutProblem

; #FUNCTION# ====================================================================================================================
; Name...........: _MoveLeg
; Description ...: MultiMonitor=4: moves the slide window $hWnd horizontally from x $iFrom to x $iTo (at y $iY) with the
;                  constant speed $MOVE_PX_PER_SEC - the same speed on every computer, independent of the refresh rate.
;                  How it stays smooth:
;                  - every frame waits for the next screen refresh of the desktop compositor (DwmFlush), so the window is
;                    moved exactly once per refresh, and the time is taken right after DwmFlush (very regular);
;                  - the position is calculated from the elapsed time: x = start + speed * time (rounded to whole pixels).
;                    At 60 Hz and 120 px/s this gives exactly 2 px in every frame (as tested); at 144 Hz about 0.83 px per
;                    frame, i.e. 1 px in most frames and 0 px in some - at such high refresh rates a frame lasts only 7 ms,
;                    so this is not visible, and the speed is exactly the same as at 60 Hz;
;                  - if a frame is dropped (system busy), the next position catches up, the speed stays correct;
;                  - NO soft curve: near the turning points it gave steps of 1 px only every few frames = visible judder.
;                  If DwmFlush is not available, Sleep(10) is used (same speed, less smooth).
;                  Only the window position changes (SetWindowPos), the slide is not drawn again.
;                  The log shows the duration, frames, frames per second and the longest frame (for judging the smoothness).
; Return values .: True - way finished, False - user input or window closed (screensaver ends)
; ===============================================================================================================================
Func _MoveLeg($hWnd, $iFrom, $iTo, $iY)
	;start the time exactly at a screen refresh: then the times of the following frames are (almost) exact multiples of
	;the refresh period and the rounded positions give the same step in every frame (e.g. always 2 px at 60 Hz) - started
	;at a random moment, the rounding could alternate between 1 and 3 px
	DllCall("dwmapi.dll", "long", "DwmFlush")
	Local $hTimer = TimerInit(), $fNow = 0, $fLast = 0, $fMaxGap = 0, $iFrames = 0
	Local $bDwm = True, $aRet, $iX = $iFrom, $iLastX = $iFrom, $iDir = ($iTo >= $iFrom) ? 1 : -1
	Local $iDist = Abs($iTo - $iFrom)
	Logfile("Move " & $iFrom & " -> " & $iTo & ": " & $MOVE_PX_PER_SEC & " px/s, expected " & Round($iDist / $MOVE_PX_PER_SEC * 1000) & _
			" ms (refresh rate of the primary monitor: " & @DesktopRefresh & " Hz)")
	While 1
		If Not WinExists($hWnd) Then Return False
		;time right after the screen refresh (DwmFlush at the end of the loop) - the position follows the time
		$fNow = TimerDiff($hTimer)
		$iX = $iFrom + $iDir * Round($fNow / 1000 * $MOVE_PX_PER_SEC)
		If ($iDir = 1 And $iX > $iTo) Or ($iDir = -1 And $iX < $iTo) Then $iX = $iTo
		If $iX <> $iLastX Then
			;0x15 = SWP_NOSIZE (0x01) + SWP_NOZORDER (0x04) + SWP_NOACTIVATE (0x10) - only the position changes
			DllCall("user32.dll", "bool", "SetWindowPos", "hwnd", $hWnd, "hwnd", 0, "int", $iX, "int", $iY, "int", 0, "int", 0, "uint", 0x15)
			$iLastX = $iX
		EndIf
		$iFrames += 1
		If $fNow - $fLast > $fMaxGap Then $fMaxGap = $fNow - $fLast
		$fLast = $fNow
		If $iX = $iTo Then ExitLoop
		;wait for the next screen refresh of the desktop compositor
		If $bDwm Then
			$aRet = DllCall("dwmapi.dll", "long", "DwmFlush")
			If @error Or Not IsArray($aRet) Or $aRet[0] <> 0 Then
				$bDwm = False
				Logfile("DwmFlush not available - using Sleep(10) for the moving slide")
			EndIf
		EndIf
		If Not $bDwm Then Sleep(10)
		If _CheckUserInput() Then Return False
	WEnd
	$fNow = TimerDiff($hTimer)
	Logfile("Move " & $iFrom & " -> " & $iTo & " done: " & Round($fNow) & " ms, " & $iFrames & " frames (" & _
			Round($iFrames / ($fNow / 1000), 1) & " fps), longest frame " & Round($fMaxGap, 1) & " ms, DwmFlush: " & $bDwm)
	Return True
EndFunc   ;==>_MoveLeg

; #FUNCTION# ====================================================================================================================
; Name...........: _WanderOrder
; Description ...: MultiMonitor=3: order in which the slide moves over the displays - from left to right (X position; at the
;                  same X from top to bottom). Return value: array with the display indexes in this order
; ===============================================================================================================================
Func _WanderOrder()
	Local $iN = ($g_iDispCount > 0) ? $g_iDispCount : 1
	Local $aOrder[$iN], $i, $j, $iTmp, $bSwap
	For $i = 0 To $iN - 1
		$aOrder[$i] = $i
	Next
	;simple bubble sort - there are only a few monitors
	For $i = 0 To $iN - 2
		For $j = 0 To $iN - 2 - $i
			$bSwap = ($g_aDisp[$aOrder[$j]][$DISP_X] > $g_aDisp[$aOrder[$j + 1]][$DISP_X]) Or _
					($g_aDisp[$aOrder[$j]][$DISP_X] = $g_aDisp[$aOrder[$j + 1]][$DISP_X] And $g_aDisp[$aOrder[$j]][$DISP_Y] > $g_aDisp[$aOrder[$j + 1]][$DISP_Y])
			If $bSwap Then
				$iTmp = $aOrder[$j]
				$aOrder[$j] = $aOrder[$j + 1]
				$aOrder[$j + 1] = $iTmp
			EndIf
		Next
	Next
	Return $aOrder
EndFunc   ;==>_WanderOrder

; #FUNCTION# ====================================================================================================================
; Name...........: _WanderNextSlide
; Description ...: MultiMonitor=3: the slide that follows $iCurrent (0 = none yet) - random order (Random=1, never the current
;                  slide again) or sequential order 1, 2, 3, ...
; ===============================================================================================================================
Func _WanderNextSlide($iCurrent)
	If $randomslide = 1 Then Return _NextRandomSlide("", ($iCurrent > 0) ? "|" & $iCurrent & "|" : "")
	Return Mod($iCurrent, $numberofslides) + 1
EndFunc   ;==>_WanderNextSlide

; #FUNCTION# ====================================================================================================================
; Name...........: _NextRandomSlide
; Description ...: Random slide order like shuffling a deck of cards: every slide is shown exactly once per round, in random
;                  order. When all slides have been shown, a new round starts.
; Parameters ....: $sPicked  - slides already chosen for other displays in this change ("|3|5|") - never chosen again
;                  $sCurrent - slides currently shown ("|3|5|") - avoided, so no display shows the same slide twice in a
;                              row and no slide moves directly to another display (only if there are enough slides)
; Return values .: number of the next slide (1..$numberofslides)
; ===============================================================================================================================
Func _NextRandomSlide($sPicked, $sCurrent)
	If $numberofslides <= 1 Then Return 1 ;only one slide - nothing to choose from

	;1. slides not shown yet in this round, not picked, not currently shown
	Local $aCand = _RandomCandidates($sPicked, $sCurrent, True)
	If $aCand[0] = 0 Then
		;2. this round is used up (the remaining slides, if any, are currently shown anyway) - start a new round
		Logfile("All slides of this round have been shown, starting a new random round")
		_ResetShownSlides()
		$aCand = _RandomCandidates($sPicked, $sCurrent, True)
	EndIf
	;3./4. more displays than slides: allow currently shown slides, then any slide not picked yet
	If $aCand[0] = 0 Then $aCand = _RandomCandidates($sPicked, "", False)
	If $aCand[0] = 0 Then $aCand = _RandomCandidates("", "", False)

	Local $iNext = $aCand[Random(1, $aCand[0], 1)]
	$g_aSlideShown[$iNext] = True
	Logfile("Random slide " & $iNext & " chosen from " & $aCand[0] & " candidate(s)")
	Return $iNext
EndFunc   ;==>_NextRandomSlide

; #FUNCTION# ====================================================================================================================
; Name...........: _RandomCandidates
; Description ...: Returns the slides that may be chosen by _NextRandomSlide(): array with the number of candidates in [0] and the
;                  slide numbers in [1]..[n]
;                  Parameters: $sPicked, $sCurrent - slides to exclude ("|3|5|"), $bOnlyNotShown - only slides not shown in this round
; ===============================================================================================================================
Func _RandomCandidates($sPicked, $sCurrent, $bOnlyNotShown)
	Local $aCand[$numberofslides + 1], $i
	$aCand[0] = 0
	For $i = 1 To $numberofslides
		If StringInStr($sPicked, "|" & $i & "|") Then ContinueLoop
		If StringInStr($sCurrent, "|" & $i & "|") Then ContinueLoop
		If $bOnlyNotShown And $g_aSlideShown[$i] = True Then ContinueLoop
		$aCand[0] += 1
		$aCand[$aCand[0]] = $i
	Next
	Return $aCand
EndFunc   ;==>_RandomCandidates

; #FUNCTION# ====================================================================================================================
; Name...........: _ResetShownSlides
; Description ...: Starts a new round of the random order: marks all slides as not shown yet
; ===============================================================================================================================
Func _ResetShownSlides()
	For $i = 1 To $numberofslides
		$g_aSlideShown[$i] = False
	Next
EndFunc   ;==>_ResetShownSlides

; #FUNCTION# ====================================================================================================================
; Name...........: _CheckUserInput
; Description ...: Ends the screensaver on ANY keyboard or mouse input (any key, any mouse button, mouse wheel, movement
;                  on any monitor). Uses GetLastInputInfo, which reports the time of the last input of the whole session.
;                  During the first 1000 ms the baseline is updated continuously, so input from just before the start
;                  (e.g. releasing a key) does not end the screensaver - same grace period as in CloseScreenSaver().
; Return values .: True if input was detected and the screensaver was closed, otherwise False
; ===============================================================================================================================
Func _CheckUserInput()
	If _UserInputDetected() Then
		Logfile("User input detected (keyboard or mouse), closing screensaver")
		CloseScreenSaver()
		Return True
	EndIf
	Return False
EndFunc   ;==>_CheckUserInput

; #FUNCTION# ====================================================================================================================
; Name...........: _UserInputDetected
; Description ...: True if there was keyboard or mouse input since the screensaver started (after the 1 second grace
;                  period). Only detects, does not close anything - see _CheckUserInput().
; ===============================================================================================================================
Func _UserInputDetected()
	Local $iTick = _GetLastInputTick()
	If $iTick = 0 Then Return False ;GetLastInputInfo failed - rely on hotkeys and GUI events only

	If TimerDiff($h_Main_Timer) < 1000 Then
		$i_LastInputBaseline = $iTick
		Return False
	EndIf
	Return $iTick <> $i_LastInputBaseline
EndFunc   ;==>_UserInputDetected

; #FUNCTION# ====================================================================================================================
; Name...........: _GetLastInputTick
; Description ...: Returns the tick count (ms since system start) of the last keyboard or mouse input, 0 on error
; ===============================================================================================================================
Func _GetLastInputTick()
	Local $tLII = DllStructCreate("uint cbSize;dword dwTime")
	DllStructSetData($tLII, "cbSize", DllStructGetSize($tLII))
	Local $aRet = DllCall("user32.dll", "bool", "GetLastInputInfo", "struct*", $tLII)
	If @error Or Not IsArray($aRet) Or Not $aRet[0] Then Return 0
	Return DllStructGetData($tLII, "dwTime")
EndFunc   ;==>_GetLastInputTick

;===============================================================================================================================
; GENERAL HELPER FUNCTIONS
;===============================================================================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: OnAutoItExit
; Description ...: Called when the script ends (registered with OnAutoItExitRegister): shows the mouse cursor again and shuts down
;                  GDI+ (started once with _GDIPlus_Startup() before the slides are prepared)
; ===============================================================================================================================
Func OnAutoItExit()
	_WinAPI_ShowCursor(1)
	_GDIPlus_Shutdown()
EndFunc   ;==>OnAutoItExit

; #FUNCTION# ====================================================================================================================
; Name...........: _MsgBox
; Description ...: Message box with a parent window (modal to $mainGUI), Unicode version so that all languages are displayed correctly
;                  Parameters / return value: as MessageBox() of the Windows API (type flags, title, text, parent window)
;                  If DllCall fails, 0 is returned and @error is set to 1
;                  Currently not used (the "About" message box was integrated into the settings dialog) - kept for later use
; ===============================================================================================================================
Func _MsgBox($MsgBoxType, $MsgBoxTitle, $MsgBoxText, $mainGUI = 0)
	;MessageBoxW + wstr (Unicode) - the ANSI version MessageBox/str cannot display e.g. Chinese or Russian texts
	Local $ret = DllCall("user32.dll", "int", "MessageBoxW", _
			"hwnd", $mainGUI, _
			"wstr", $MsgBoxText, _
			"wstr", $MsgBoxTitle, _
			"int", $MsgBoxType)
	;save @error at once - every following function call (IsArray, LogFile) resets it
	Local $iError = @error
	;DllCall returns no array if the call itself fails (@error set) - $ret[0] would then end the program with a hard error
	If $iError Or Not IsArray($ret) Then
		LogFile("Error: _MsgBox - DllCall MessageBoxW failed, @error=" & $iError & ", title: " & $MsgBoxTitle)
		Return SetError(1, 0, 0)
	EndIf
	Return $ret[0]
EndFunc   ;==>_MsgBox

;===============================================================================================================================
; LANGUAGE AND DPI
;===============================================================================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: _GetLanguageIndex
; Description ...: Determines the language of the Windows user interface and returns the matching column in $aLangText.
;                  Uses the display language of the current user (GetUserDefaultUILanguage), falls back to @OSLang.
;                  Unsupported languages result in English (column 1).
; ===============================================================================================================================
Func _GetLanguageIndex()
	Local $iLangID
	Local $aRet = DllCall("kernel32.dll", "ushort", "GetUserDefaultUILanguage")
	If @error Or Not IsArray($aRet) Or $aRet[0] = 0 Then
		$iLangID = Dec(@OSLang)
	Else
		$iLangID = $aRet[0]
	EndIf

	Local $iIndex
	Switch BitAND($iLangID, 0x3FF) ;primary language id (lower 10 bits of the LANGID)
		Case 0x07 ;German
			$iIndex = 2
		Case 0x0A ;Spanish
			$iIndex = 3
		Case 0x0C ;French
			$iIndex = 4
		Case 0x16 ;Portuguese
			$iIndex = 5
		Case 0x04 ;Chinese (all variants, texts are in Simplified Chinese)
			$iIndex = 6
		Case 0x19 ;Russian
			$iIndex = 7
		Case Else ;English and all unsupported languages
			$iIndex = 1
	EndSwitch
	Logfile("UI language id: 0x" & Hex($iLangID, 4) & ", using language column " & $iIndex)
	Return $iIndex
EndFunc   ;==>_GetLanguageIndex

; #FUNCTION# ====================================================================================================================
; Name...........: _Lng
; Description ...: Returns the text for $sKey in the current user interface language (falls back to English),
;                  %s is replaced by the name of the screensaver
; ===============================================================================================================================
Func _Lng($sKey)
	Local $sText = ""
	For $i = 0 To UBound($aLangText) - 1
		If $aLangText[$i][0] = $sKey Then
			$sText = $aLangText[$i][$g_iLang]
			If $sText = "" Then $sText = $aLangText[$i][1]
			ExitLoop
		EndIf
	Next
	If $sText = "" Then $sText = $sKey ;unknown key - show the key itself instead of nothing
	$sText = StringReplace($sText, "\n", @CRLF) ;line breaks in tooltips
	Return StringReplace($sText, "%s", $s_DisplayName)
EndFunc   ;==>_Lng

; #FUNCTION# ====================================================================================================================
; Name...........: _SetDpiAwareness
; Description ...: Makes the process DPI aware, so Windows reports real screen pixels and does not stretch the windows.
;                  Tries the best mode first and falls back for older Windows versions:
;                  1. per monitor v2  (Windows 10 1703+)  SetProcessDpiAwarenessContext(-4)
;                  2. per monitor     (Windows 8.1+)      SetProcessDpiAwareness(2)
;                  3. system aware    (Windows Vista+)    SetProcessDPIAware()
; ===============================================================================================================================
Func _SetDpiAwareness()
	Local $aRet = DllCall("user32.dll", "bool", "SetProcessDpiAwarenessContext", "handle", -4) ;DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2
	If Not @error And IsArray($aRet) And $aRet[0] Then
		Logfile("DPI awareness: per monitor v2")
		Return
	EndIf
	$aRet = DllCall("shcore.dll", "long", "SetProcessDpiAwareness", "int", 2) ;PROCESS_PER_MONITOR_DPI_AWARE
	If Not @error And IsArray($aRet) And $aRet[0] = 0 Then
		Logfile("DPI awareness: per monitor")
		Return
	EndIf
	$aRet = DllCall("user32.dll", "bool", "SetProcessDPIAware")
	If Not @error And IsArray($aRet) And $aRet[0] Then
		Logfile("DPI awareness: system")
		Return
	EndIf
	Logfile("DPI awareness could not be set")
EndFunc   ;==>_SetDpiAwareness

; #FUNCTION# ====================================================================================================================
; Name...........: _GetDpiScale
; Description ...: Returns the scaling factor of the system DPI (1.0 = 96 DPI = 100 %, 1.5 = 144 DPI = 150 %, ...)
; ===============================================================================================================================
Func _GetDpiScale()
	Local Const $LOGPIXELSX_ = 88
	Local $hDC = _WinAPI_GetDC(0)
	Local $iDpi = _WinAPI_GetDeviceCaps($hDC, $LOGPIXELSX_)
	_WinAPI_ReleaseDC(0, $hDC)
	If $iDpi <= 0 Then $iDpi = 96
	Logfile("System DPI: " & $iDpi & " (scale " & Round($iDpi / 96, 2) & ")")
	Return $iDpi / 96
EndFunc   ;==>_GetDpiScale

; #FUNCTION# ====================================================================================================================
; Name...........: _DPI
; Description ...: Scales a size or position given for 100 % (96 DPI) to the current DPI, see $g_fDpiScale
; ===============================================================================================================================
Func _DPI($iValue)
	Return Round($iValue * $g_fDpiScale)
EndFunc   ;==>_DPI

;===============================================================================================================================
; PREVIEW HELPERS (process list)
;===============================================================================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: __ProcessSnapshot
; Description ...: Reads the process list (CreateToolhelp32Snapshot / Process32FirstW / Process32NextW) into two arrays:
;                  $aPid[n] = process id, $aParent[n] = id of its parent process, [0] = number of processes.
;                  PROCESSENTRY32W with ulong_ptr / handle types - correct for 32 and 64 bit.
; Return values .: number of processes, 0 and @error = 1 if the process list could not be read
; ===============================================================================================================================
Func __ProcessSnapshot(ByRef $aPid, ByRef $aParent)
	Local Const $TH32CS_SNAPPROCESS = 0x00000002
	Local $aSnap = DllCall("kernel32.dll", "handle", "CreateToolhelp32Snapshot", "dword", $TH32CS_SNAPPROCESS, "dword", 0)
	If @error Or Not IsArray($aSnap) Or $aSnap[0] = Ptr(-1) Or $aSnap[0] = 0 Then Return SetError(1, 0, 0)
	Local $hSnap = $aSnap[0]
	Local $tEntry = DllStructCreate("dword dwSize;dword cntUsage;dword th32ProcessID;ulong_ptr th32DefaultHeapID;dword th32ModuleID;" & _
			"dword cntThreads;dword th32ParentProcessID;long pcPriClassBase;dword dwFlags;wchar szExeFile[260]")
	DllStructSetData($tEntry, "dwSize", DllStructGetSize($tEntry))
	Local $iCount = 0, $aRet
	ReDim $aPid[257]
	ReDim $aParent[257]
	$aRet = DllCall("kernel32.dll", "bool", "Process32FirstW", "handle", $hSnap, "struct*", $tEntry)
	While Not @error And IsArray($aRet) And $aRet[0]
		$iCount += 1
		If $iCount >= UBound($aPid) Then
			ReDim $aPid[$iCount * 2]
			ReDim $aParent[$iCount * 2]
		EndIf
		$aPid[$iCount] = DllStructGetData($tEntry, "th32ProcessID")
		$aParent[$iCount] = DllStructGetData($tEntry, "th32ParentProcessID")
		$aRet = DllCall("kernel32.dll", "bool", "Process32NextW", "handle", $hSnap, "struct*", $tEntry)
	WEnd
	DllCall("kernel32.dll", "bool", "CloseHandle", "handle", $hSnap)
	$aPid[0] = $iCount
	$aParent[0] = $iCount
	Return $iCount
EndFunc   ;==>__ProcessSnapshot

; #FUNCTION# ====================================================================================================================
; Name...........: _ProcessParent
; Description ...: Returns the process id of the parent process of $iPid (used in preview mode: the parent is the process
;                  of the Windows screensaver dialog)
; Return values .: parent process id; 0 and @error = 1 if it could not be found
; ===============================================================================================================================
Func _ProcessParent($iPid)
	Local $aPid[1], $aParent[1]
	If Not __ProcessSnapshot($aPid, $aParent) Then Return SetError(1, 0, 0)
	For $i = 1 To $aPid[0]
		If $aPid[$i] = $iPid Then Return $aParent[$i]
	Next
	Return SetError(1, 0, 0)
EndFunc   ;==>_ProcessParent

; #FUNCTION# ====================================================================================================================
; Name...........: _ProcessChildCount
; Description ...: Returns the number of child processes of $iPid (used in preview mode: a second child of the dialog
;                  process means another screensaver was selected)
; Return values .: number of child processes (0 if there are none or the process list could not be read)
; ===============================================================================================================================
Func _ProcessChildCount($iPid)
	Local $aPid[1], $aParent[1], $iCount = 0
	If Not __ProcessSnapshot($aPid, $aParent) Then Return 0
	For $i = 1 To $aPid[0]
		If $aParent[$i] = $iPid And $aPid[$i] <> $iPid Then $iCount += 1
	Next
	Return $iCount
EndFunc   ;==>_ProcessChildCount

;===============================================================================================================================
; SHOWING THE SLIDES (layered windows, fades)
;===============================================================================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: _ShowSlideStatic
; Description ...: Shows a slide in the picture control $id_PreviewPic - used for the preview on Windows 7 and older,
;                  where layered child windows are not supported (no fades)
; ===============================================================================================================================
Func _ShowSlideStatic($hSlideHBitmap)
	Local Const $STM_SETIMAGE_ = 0x0172, $STM_GETIMAGE_ = 0x0173, $IMAGE_BITMAP_ = 0, $LR_CREATEDIBSECTION_ = 0x2000
	;the control deletes the previous bitmap when a new one is set (see below), so it must get a COPY - the slide bitmap
	;itself is still needed for the next round
	Local $aCopy = DllCall("user32.dll", "handle", "CopyImage", "handle", $hSlideHBitmap, "uint", $IMAGE_BITMAP_, _
			"int", 0, "int", 0, "uint", $LR_CREATEDIBSECTION_)
	If @error Or Not IsArray($aCopy) Or Not $aCopy[0] Then Return
	Local $hHBitmap = $aCopy[0]
	;set the new bitmap; the control returns the previous one, which has to be deleted
	Local $hPrevious = GUICtrlSendMsg($id_PreviewPic, $STM_SETIMAGE_, $IMAGE_BITMAP_, $hHBitmap)
	If $hPrevious Then _WinAPI_DeleteObject($hPrevious)
	;for 32 bit bitmaps the control may keep its own copy - then our HBITMAP is not used and must be deleted as well
	If GUICtrlSendMsg($id_PreviewPic, $STM_GETIMAGE_, $IMAGE_BITMAP_, 0) <> $hHBitmap Then _WinAPI_DeleteObject($hHBitmap)
EndFunc   ;==>_ShowSlideStatic

; #FUNCTION# ====================================================================================================================
; Name...........: _FadeAll
; Description ...: Fades the slide windows of ALL displays synchronously (every fade step updates all windows), each window
;                  shows the slide bitmap currently assigned to its display (see _SlideBitmap)
; Parameters ....: $bTop     - True: the top windows (crossfade), False: the lower slide windows
;                  $iFadeDir - 0 = fade out, 1 = fade in, 2 = show instantly (alpha 255), 3 = hide instantly (alpha 0)
;                  $iDuration - duration of the fade in ms for 0/1 (ignored for 2/3)
;                  $iOnly     - optional: only this display is faded (-1 = all displays)
;                  $iInverse  - optional (with $iOnly): this display is faded in the OPPOSITE direction at the same time
;                               (alpha 255 - alpha), e.g. fade in on one monitor while fading out on another (MultiMonitor=3)
; Remarks .......: Time based: the alpha value is calculated from the elapsed time and the fade curve (_FadeCurve), so the
;                  fade takes $iDuration ms on every system - a slow system (4K, several monitors) only draws fewer frames.
;                  Frames with an unchanged alpha value are skipped. User input stops the fade at once (screensaver mode);
;                  the windows are always set to the exact end value (0 or 255) at the end.
; ===============================================================================================================================
Func _FadeAll($bTop, $iFadeDir, $iDuration, $iOnly = -1, $iInverse = -1)
	If $b_PreviewNoLayered Then
		;preview on Windows 7 and older: no layered window - show the new slide instantly, ignore fade out / hide
		If Not $bTop And ($iFadeDir = 1 Or $iFadeDir = 2) Then _ShowSlideStatic(_SlideBitmap(0))
		Return
	EndIf

	Local $iN = $g_iDispCount, $d, $d2, $hBmp, $iActive = 0
	If $iN < 1 Then Return
	Local $aWnd[$iN], $aScrDC[$iN], $aMemDC[$iN], $aOld[$iN], $aSize[$iN], $aBmp[$iN], $aOwnDC[$iN]
	;the slide bitmaps were prepared once in ScreenSaver() - they are only selected into a memory DC here, no copy or
	;conversion per fade, and they are NOT deleted here (they are reused for the next round)
	;IMPORTANT: a bitmap can only be selected into ONE device context at a time - SelectObject fails for a second DC.
	;Displays with the same resolution that show the same slide (MultiMonitor=1, or the same slide by chance) use the
	;SAME bitmap, so they share one memory DC ($aOwnDC = True only for the display that created it). Before, every
	;display had its own memory DC, the selection failed for the 2nd/3rd display and their windows stayed empty (black).
	For $d = 0 To $iN - 1
		$aWnd[$d] = $bTop ? $g_aDisp[$d][$DISP_WNDTOP] : $g_aDisp[$d][$DISP_WND]
		$aOwnDC[$d] = False
		If $iOnly >= 0 And $d <> $iOnly And $d <> $iInverse Then $aWnd[$d] = 0 ;display not part of this fade
		$hBmp = _SlideBitmap($d)
		$aBmp[$d] = $hBmp
		If $aWnd[$d] = 0 Or $hBmp = 0 Or Not WinExists($aWnd[$d]) Then ;window already closed (e.g. by user input)
			$aWnd[$d] = 0
			ContinueLoop
		EndIf
		$aScrDC[$d] = _WinAPI_GetDC($aWnd[$d])
		;is this bitmap already selected into the memory DC of a previous display? Then use that DC as well
		$aMemDC[$d] = 0
		For $d2 = 0 To $d - 1
			If $aWnd[$d2] <> 0 And $aOwnDC[$d2] And $aBmp[$d2] = $hBmp Then
				$aMemDC[$d] = $aMemDC[$d2]
				ExitLoop
			EndIf
		Next
		If $aMemDC[$d] = 0 Then
			$aMemDC[$d] = _WinAPI_CreateCompatibleDC($aScrDC[$d])
			$aOld[$d] = _WinAPI_SelectObject($aMemDC[$d], $hBmp)
			$aOwnDC[$d] = True
		EndIf
		$aSize[$d] = DllStructCreate($tagSIZE)
		DllStructSetData($aSize[$d], "X", $g_aDisp[$d][$DISP_W])
		DllStructSetData($aSize[$d], "Y", $g_aDisp[$d][$DISP_H])
		$iActive += 1
	Next
	If $iActive = 0 Then Return

	Local $tSource = DllStructCreate($tagPOINT)
	Local $tBlend = DllStructCreate($tagBLENDFUNCTION)
	DllStructSetData($tBlend, "Format", 1)
	Local $hDLL = DllOpen("user32.dll")
	Switch $iFadeDir
		Case 0, 1
			;0 = fade out (255 -> 0), 1 = fade in (0 -> 255)
			If $iDuration < 1 Then $iDuration = 1
			Local $hFade = TimerInit(), $fT, $iAlpha, $iLastAlpha = -1, $iFrames = 0
			While 1
				;t = share of the elapsed time (0..1), the curve gives the share of the fade (0..1), see _FadeCurve
				$fT = TimerDiff($hFade) / $iDuration
				If $fT >= 1 Then ExitLoop
				$iAlpha = Round(255 * _FadeCurve($fT))
				If $iFadeDir = 0 Then $iAlpha = 255 - $iAlpha
				;only draw if the alpha value changed - saves UpdateLayeredWindow calls on fast systems
				If $iAlpha <> $iLastAlpha Then
					__SetAlphaAll($hDLL, $aWnd, $aScrDC, $aMemDC, $aSize, $tSource, $tBlend, $iAlpha, $iInverse)
					$iLastAlpha = $iAlpha
					$iFrames += 1
				EndIf
				Sleep(10)
				If $b_ScreenSaverMode And _CheckUserInput() Then ExitLoop ;input during the fade - stop immediately
			WEnd
			;always finish exactly at the end value (also when the fade was stopped by user input)
			__SetAlphaAll($hDLL, $aWnd, $aScrDC, $aMemDC, $aSize, $tSource, $tBlend, ($iFadeDir = 1) ? 0xFF : 0, $iInverse)
			LogFile("Fade " & (($iFadeDir = 1) ? "in" : "out") & ($bTop ? " (crossfade)" : "") & ": planned " & $iDuration & _
					" ms, real " & Round(TimerDiff($hFade)) & " ms, " & $iFrames & " frames, " & $iActive & " window(s)" & _
					(($iOnly >= 0) ? ", display " & $iOnly + 1 & (($iInverse >= 0) ? " (display " & $iInverse + 1 & " inverse)" : "") : ""))
		Case 2
			__SetAlphaAll($hDLL, $aWnd, $aScrDC, $aMemDC, $aSize, $tSource, $tBlend, 0xFF, $iInverse)
		Case 3
			__SetAlphaAll($hDLL, $aWnd, $aScrDC, $aMemDC, $aSize, $tSource, $tBlend, 0, $iInverse)
	EndSwitch
	DllClose($hDLL)

	;Cleanup per window: release the window DC; the display that created a memory DC deselects the slide bitmap (it stays
	;alive) and deletes the DC - shared DCs are deleted only once
	For $d = 0 To $iN - 1
		If $aWnd[$d] = 0 Then ContinueLoop
		If $aOwnDC[$d] Then
			_WinAPI_SelectObject($aMemDC[$d], $aOld[$d])
			_WinAPI_DeleteDC($aMemDC[$d])
		EndIf
		_WinAPI_ReleaseDC($aWnd[$d], $aScrDC[$d])
	Next
EndFunc   ;==>_FadeAll

; #FUNCTION# ====================================================================================================================
; Name...........: _FadeCurve
; Description ...: Fade curve of _FadeAll: converts the share of the elapsed time t (0..1) into the share of the fade e (0..1)
;                  Fade in: alpha = 255 * e,  fade out: alpha = 255 * (1 - e)
;
;                  Curve: "smoothstep"   e(t) = t^2 * (3 - 2t)  =  3t^2 - 2t^3
;
;                  e
;                  1.0 |                        . . . . *
;                      |                    . '
;                      |                 .'
;                  0.5 |- - - - - - - - *            the fade starts softly, is fastest in the middle
;                      |              .'             and ends softly
;                      |          . '
;                  0.0 * . . . .  ________________________ t
;                      0              0.5              1.0
;
;                  t    0     0.1    0.25   0.5    0.75   0.9    1
;                  e    0     0.028  0.156  0.5    0.844  0.972  1
;
;                  - slope 0 at t = 0 and t = 1 (e'(t) = 6t - 6t^2): no hard start or stop of the brightness change
;                  - slope 1.5 at t = 0.5: in the middle the fade is 1.5 times as fast as a linear fade
;                  - symmetric: e(1 - t) = 1 - e(t), half of the fade is reached after half of the time; this is why
;                    fade in and fade out (and the crossfade) look alike
;                  - linear fade instead: Return $fT
; ===============================================================================================================================
Func _FadeCurve($fT)
	If $fT <= 0 Then Return 0
	If $fT >= 1 Then Return 1
	Return $fT * $fT * (3 - 2 * $fT)
EndFunc   ;==>_FadeCurve

;sets the same alpha value on all active windows of _FadeAll() (window position unchanged: pptDst = 0);
;the display $iInverse gets the opposite value 255 - $iAlpha (simultaneous fade out/in on two monitors, MultiMonitor=3)
Func __SetAlphaAll($hDLL, ByRef $aWnd, ByRef $aScrDC, ByRef $aMemDC, ByRef $aSize, $tSource, $tBlend, $iAlpha, $iInverse = -1)
	For $d = 0 To UBound($aWnd) - 1
		If $aWnd[$d] = 0 Then ContinueLoop
		DllStructSetData($tBlend, "Alpha", ($d = $iInverse) ? 255 - $iAlpha : $iAlpha)
		DllCall($hDLL, "bool", "UpdateLayeredWindow", "hwnd", $aWnd[$d], "handle", $aScrDC[$d], "ptr", 0, "struct*", $aSize[$d], _
				"handle", $aMemDC[$d], "struct*", $tSource, "dword", 0, "struct*", $tBlend, "dword", $ULW_ALPHA)
	Next
EndFunc   ;==>__SetAlphaAll

;===============================================================================================================================
; SETTINGS (settings.ini) AND TEXT RESOURCES
;===============================================================================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: _DetectSlides
; Description ...: Finds out which slide folders data\slide1 .. data\slide$MAX_SLIDES were embedded into the exe: a slide exists
;                  if at least one of its resources background (JPG_n-BG), picture (JPG_n) or text (TXT_n) exists - a
;                  folder with only a settings.ini (SET_n) would just show the default content and is ignored.
;                  Fills $g_aSlideId[1..count] with the folder numbers in ascending order (gaps are allowed).
;                  Without any slide folder the default slide is shown: count 1, $g_aSlideId[1] = 0.
; Return values .: number of slides that are shown ($numberofslides)
; ===============================================================================================================================
Func _DetectSlides()
	Local $iCount = 0, $n, $sList = ""
	;handle of the exe itself (NULL = the module of the current process)
	Local $aModule = DllCall("kernel32.dll", "handle", "GetModuleHandleW", "ptr", 0)
	Local $hModule = (@error Or Not IsArray($aModule)) ? 0 : $aModule[0]
	For $n = 1 To $MAX_SLIDES
		If _ResourceExists($hModule, "JPG_" & $n & "-BG") Or _ResourceExists($hModule, "JPG_" & $n) Or _ResourceExists($hModule, "TXT_" & $n) Then
			$iCount += 1
			$g_aSlideId[$iCount] = $n
			$sList &= ($sList = "" ? "" : ", ") & "slide" & $n
		ElseIf _ResourceExists($hModule, "SET_" & $n) Then
			Logfile("Folder slide" & $n & " only contains a settings.ini (no background, picture or text) - ignored")
		EndIf
	Next
	If $iCount = 0 Then
		Logfile("No slide folders (data\slide1 .. data\slide" & $MAX_SLIDES & ") found - showing the default slide only")
		$g_aSlideId[1] = 0
		Return 1
	EndIf
	Logfile($iCount & " slide(s) found: " & $sList)
	Return $iCount
EndFunc   ;==>_DetectSlides

;True if the exe contains the RT_RCDATA resource $sName (#AutoIt3Wrapper_Res_File_Add ..., RT_RCDATA, $sName)
Func _ResourceExists($hModule, $sName)
	;RT_RCDATA = 10, passed as MAKEINTRESOURCE (a number instead of a string pointer)
	Local $aRet = DllCall("kernel32.dll", "handle", "FindResourceW", "handle", $hModule, "wstr", $sName, "ptr", 10)
	If @error Or Not IsArray($aRet) Then Return False
	Return $aRet[0] <> 0
EndFunc   ;==>_ResourceExists

; #FUNCTION# ====================================================================================================================
; Name...........: GetSlideSetting
; Description ...: Loads the [Slide] settings of slide $slide (settings.ini = resource SET_n) into the global slide variables
;                  ($headlineposx, $textsize, ...). Every value is validated and falls back to SET_0 and then to the hard coded
;                  default (see _ReadSlideInt). Parameter: $slide - slide number, 0 = default slide
; ===============================================================================================================================
Func GetSlideSetting($slide = 0)
	;all values are validated - a missing or invalid value falls back to SET_0 and then to the hard coded default,
	;invalid values are logged (see _ReadSlideInt, _ReadSlideColor, _ReadSlideString)
	;the ranges refer to the 1920x1080 slide canvas

	Local $Settings = _GetResourceText("SET_" & $slide)
	If $Settings = "" Then
		LogFile("No Settings for slide " & $slide & " found, using default settings")
		$Settings = _GetResourceText("SET_0")
	Else
		Logfile("Settings for slide " & $slide & " found")
	EndIf

	;slide settings
	;headline
	;parameters of _ReadSlideInt: ini, key, default, min, max
	;top left corner of headline
	$headlineposx = _ReadSlideInt($Settings, "headlineposx", 120, 0, 1920)
	LogFile("$headlineposx:" & $headlineposx)
	$headlineposy = _ReadSlideInt($Settings, "headlineposy", 230, 0, 1080)
	LogFile("$headlineposy:" & $headlineposy)
	$headlinesize = _ReadSlideInt($Settings, "headlinesize", 45, 6, 200) ;size headline
	LogFile("$headlinesize:" & $headlinesize)
	$headlinefont = _ReadSlideString($Settings, "headlinefont", "Verdana") ;font headline
	LogFile("$headlinefont:" & $headlinefont)
	$headlinespace = _ReadSlideInt($Settings, "headlinespace", 70, 0, 1080) ;space between the two lines of the headline
	LogFile("$headlinespace:" & $headlinespace)
	$headlinecolor = _ReadSlideColor($Settings, "headlinecolor", 0xFFF38315) ;orange - Alpha, Red, Green and Blue components of brush
	LogFile("$headlinecolor:0x" & Hex($headlinecolor, 8))
	$headlinestyle = _ReadSlideInt($Settings, "headlinestyle", 1, 0, 15) ;bold - GDI+ font style: 1 bold, 2 italic, 4 underline, 8 strikeout (combinable)
	LogFile("$headlinestyle:" & $headlinestyle)


	;text
	;top left corner of text = position of the FIRST text line (line 3 of lines.txt), the following lines are textspace below
	$textposx = _ReadSlideInt($Settings, "textposx", 120, 0, 1920)
	LogFile("$textposx:" & $textposx)
	$textposy = _ReadSlideInt($Settings, "textposy", 436, 0, 1080) ;436 = old default 280 + 3 * 52, same position as before
	LogFile("$textposy:" & $textposy)
	$textsize = _ReadSlideInt($Settings, "textsize", 28, 6, 200) ;size text
	LogFile("$textsize:" & $textsize)
	$textfont = _ReadSlideString($Settings, "textfont", "Verdana") ;font text
	LogFile("$textfont:" & $textfont)
	$textspace = _ReadSlideInt($Settings, "textspace", 52, 0, 1080) ;space between lines of the text
	LogFile("$textspace:" & $textspace)
	$textcolor = _ReadSlideColor($Settings, "textcolor", 0xFF000000) ;black - Alpha, Red, Green and Blue components of brush
	LogFile("$textcolor:0x" & Hex($textcolor, 8))
	$textstyle = _ReadSlideInt($Settings, "textstyle", 0, 0, 15) ;not bold - GDI+ font style, see headlinestyle
	LogFile("$textstyle:" & $textstyle)

	;center of the picture
	$picturecenterx = _ReadSlideInt($Settings, "picturecenterx", 1450, 0, 1920)
	LogFile("$picturecenterx:" & $picturecenterx)
	$picturecentery = _ReadSlideInt($Settings, "picturecentery", 450, 0, 1080)
	LogFile("$picturecentery:" & $picturecentery)

	;picture
	;max size of picture
	$maxpicturewidth = _ReadSlideInt($Settings, "maxpicturewidth", 700, 1, 1920)
	LogFile("$maxpicturewidth:" & $maxpicturewidth)
	$maxpictureheight = _ReadSlideInt($Settings, "maxpictureheight", 700, 1, 1080)
	LogFile("$maxpictureheight:" & $maxpictureheight)

EndFunc   ;==>GetSlideSetting

; #FUNCTION# ====================================================================================================================
; Name...........: _ReadSlideInt / _ReadSlideColor / _ReadSlideString
; Description ...: Read one key from the [Slide] section with validation and a two-stage fallback:
;                  1. slide specific settings.ini (SET_n)
;                  2. default settings.ini (SET_0)
;                  3. hard coded default value
;                  A value that is missing OR invalid at one stage falls back to the next stage.
;                  So a slide specific settings.ini only needs to contain the values that differ from the defaults.
; Parameters ....: $sSlideIni    - content of the slide specific settings.ini (or of SET_0 if the slide has none)
;                  $sKey         - key name in section [Slide]
;                  $vHardDefault - value used if the key is neither valid in the slide ini nor in SET_0
;                  $iMin, $iMax  - allowed range (integers only)
; ===============================================================================================================================
Func _ReadSlideInt($sSlideIni, $sKey, $iHardDefault, $iMin, $iMax)
	Local $iDefault = _ValidateInt(_IniReadString($DefaultSettings, "Slide", $sKey, ""), "SET_0 [Slide] " & $sKey, $iHardDefault, $iMin, $iMax)
	Return _ValidateInt(_IniReadString($sSlideIni, "Slide", $sKey, ""), "[Slide] " & $sKey, $iDefault, $iMin, $iMax)
EndFunc   ;==>_ReadSlideInt

Func _ReadSlideColor($sSlideIni, $sKey, $iHardDefault)
	Local $iDefault = _ValidateColor(_IniReadString($DefaultSettings, "Slide", $sKey, ""), "SET_0 [Slide] " & $sKey, $iHardDefault)
	Return _ValidateColor(_IniReadString($sSlideIni, "Slide", $sKey, ""), "[Slide] " & $sKey, $iDefault)
EndFunc   ;==>_ReadSlideColor

Func _ReadSlideString($sSlideIni, $sKey, $sHardDefault)
	Local $sDefault = StringStripWS(_IniReadString($DefaultSettings, "Slide", $sKey, ""), 3)
	If $sDefault = "" Then $sDefault = $sHardDefault
	Local $sValue = StringStripWS(_IniReadString($sSlideIni, "Slide", $sKey, ""), 3)
	If $sValue = "" Then $sValue = $sDefault
	Return $sValue
EndFunc   ;==>_ReadSlideString

; #FUNCTION# ====================================================================================================================
; Name...........: _ReadGlobalSetting
; Description ...: Reads the global setting $i ($G_* index) from settings.ini (SET_0, section [Global]) and stores it in
;                  $g_aIniGlobal; then a user setting from the settings dialog (registry, $REG_KEY) takes precedence.
;                  Missing or invalid values fall back: registry -> settings.ini -> $iDefault (invalid values are logged).
; Return values .: the value that the screensaver uses
; ===============================================================================================================================
Func _ReadGlobalSetting($i, $iDefault)
	Local $sName = $aGlobalKey[$i]
	If $i = $G_BORDERCOLOR Then
		;the alpha byte is ignored - always opaque
		$g_aIniGlobal[$i] = BitOR(_ValidateColor(_IniReadString($DefaultSettings, "Global", $sName, ""), "[Global] " & $sName, $iDefault), 0xFF000000)
	Else
		$g_aIniGlobal[$i] = _ReadIntSetting($DefaultSettings, "Global", $sName, $iDefault, $aGlobalMin[$i], $aGlobalMax[$i])
	EndIf

	Local $vValue = $g_aIniGlobal[$i]
	Local $vReg = RegRead($REG_KEY, $sName)
	If Not @error Then ;@error <> 0: key or value does not exist - keep the value of settings.ini
		If $i = $G_BORDERCOLOR Then
			$vValue = BitOR(_ValidateColor($vReg, "registry " & $sName, $vValue), 0xFF000000)
			Logfile("User setting from the registry: " & $sName & "=0x" & Hex($vValue, 8) & " (settings.ini: 0x" & Hex($g_aIniGlobal[$i], 8) & ")")
		Else
			$vValue = _ValidateInt($vReg, "registry " & $sName, $vValue, $aGlobalMin[$i], $aGlobalMax[$i])
			Logfile("User setting from the registry: " & $sName & "=" & $vValue & " (settings.ini: " & $g_aIniGlobal[$i] & ")")
		EndIf
	EndIf
	Return $vValue
EndFunc   ;==>_ReadGlobalSetting

; #FUNCTION# ====================================================================================================================
; Name...........: _FadeMs
; Description ...: Converts a SpeedIn/SpeedOut value (5..30, higher = faster) linearly into the duration of the fade in ms:
;                  5 = $FADE_MS_SLOW (2000 ms) ... 30 = $FADE_MS_FAST (500 ms), i.e. 60 ms per step
;                  (the range 5..30 comes from $aGlobalMin/$aGlobalMax; values outside are limited to it)
; ===============================================================================================================================
Func _FadeMs($iSpeed)
	Local $iMin = $aGlobalMin[$G_SPEEDIN], $iMax = $aGlobalMax[$G_SPEEDIN]
	If $iSpeed < $iMin Then $iSpeed = $iMin
	If $iSpeed > $iMax Then $iSpeed = $iMax
	Return Round($FADE_MS_SLOW - ($iSpeed - $iMin) * ($FADE_MS_SLOW - $FADE_MS_FAST) / ($iMax - $iMin))
EndFunc   ;==>_FadeMs

; #FUNCTION# ====================================================================================================================
; Name...........: _IniReadString
; Description ...: Reads the value of $sKey in the FIRST section [$sSection] of the ini data $sIni (a string, e.g. the
;                  embedded settings.ini) - like IniRead() for a file:
;                  - line breaks CRLF, LF or CR; a leading BOM character is ignored
;                  - section and key names are compared case insensitive; spaces around them, around "=" and around the
;                    value are ignored; the value is everything behind the first "="
;                  - comment lines start with ";" (leading spaces allowed); lines without "=" are ignored
; Return values .: the value, or $sDefault if the section or the key does not exist
; ===============================================================================================================================
Func _IniReadString($sIni, $sSection, $sKey, $sDefault = "")
	If StringLeft($sIni, 1) = ChrW(0xFEFF) Then $sIni = StringTrimLeft($sIni, 1)
	Local $aLines = StringSplit(StringRegExpReplace($sIni, "\r\n|\r", @LF), @LF)
	Local $sLine, $iPos, $bInSection = False
	$sSection = StringStripWS($sSection, 3)
	$sKey = StringStripWS($sKey, 3)
	For $i = 1 To $aLines[0]
		$sLine = StringStripWS($aLines[$i], 3)
		If $sLine = "" Or StringLeft($sLine, 1) = ";" Then ContinueLoop
		If StringLeft($sLine, 1) = "[" Then
			;section line "[name]": the next section after the matching one ends the search
			If $bInSection Then ExitLoop
			$iPos = StringInStr($sLine, "]")
			If $iPos Then $bInSection = (StringStripWS(StringMid($sLine, 2, $iPos - 2), 3) = $sSection)
		ElseIf $bInSection Then
			$iPos = StringInStr($sLine, "=")
			If $iPos And StringStripWS(StringLeft($sLine, $iPos - 1), 3) = $sKey Then Return StringStripWS(StringMid($sLine, $iPos + 1), 3)
		EndIf
	Next
	Return $sDefault
EndFunc   ;==>_IniReadString

; #FUNCTION# ====================================================================================================================
; Name...........: _ReadIntSetting
; Description ...: Reads an integer from an ini string and validates it, see _ValidateInt()
; ===============================================================================================================================
Func _ReadIntSetting($sIni, $sSection, $sKey, $iDefault, $iMin, $iMax)
	Return _ValidateInt(_IniReadString($sIni, $sSection, $sKey, ""), "[" & $sSection & "] " & $sKey, $iDefault, $iMin, $iMax)
EndFunc   ;==>_ReadIntSetting

; #FUNCTION# ====================================================================================================================
; Name...........: _ValidateInt
; Description ...: Converts a raw ini value into an integer within $iMin..$iMax
; Return values .: the integer, or $iDefault if the value is empty, not an integer or out of range
;                  (an invalid value is logged, an empty/missing value is not)
; ===============================================================================================================================
Func _ValidateInt($sRaw, $sName, $iDefault, $iMin, $iMax)
	$sRaw = StringStripWS($sRaw, 3)
	If $sRaw = "" Then Return $iDefault ;key missing or empty - silently use the default
	If Not StringRegExp($sRaw, '^-?\d+$') Then
		Logfile("Setting " & $sName & "=" & $sRaw & " is not an integer, using default " & $iDefault)
		Return $iDefault
	EndIf
	Local $iValue = Int($sRaw)
	If $iValue < $iMin Or $iValue > $iMax Then
		Logfile("Setting " & $sName & "=" & $iValue & " is out of range (" & $iMin & "-" & $iMax & "), using default " & $iDefault)
		Return $iDefault
	EndIf
	Return $iValue
EndFunc   ;==>_ValidateInt

; #FUNCTION# ====================================================================================================================
; Name...........: _ValidateColor
; Description ...: Converts a raw ini value in the format 0xAARRGGBB (alpha, red, green, blue) into a 32 bit ARGB value
; Return values .: the color, or $iDefault if the value is empty or not in the format 0x + 8 hex digits
;                  (an invalid value is logged, an empty/missing value is not)
; ===============================================================================================================================
Func _ValidateColor($sRaw, $sName, $iDefault)
	$sRaw = StringStripWS($sRaw, 3)
	If $sRaw = "" Then Return $iDefault ;key missing or empty - silently use the default
	If Not StringRegExp($sRaw, '(?i)^0x[0-9a-f]{8}$') Then
		Logfile("Setting " & $sName & "=" & $sRaw & " is not a color in the format 0xAARRGGBB, using default 0x" & Hex($iDefault, 8))
		Return $iDefault
	EndIf
	Return Dec(StringTrimLeft($sRaw, 2), 1) ;1 = $NUMBER_32BIT - same 32 bit value as a 0xAARRGGBB literal in the code
EndFunc   ;==>_ValidateColor

; #FUNCTION# ====================================================================================================================
; Name...........: _ResourceGetBytes
; Description ...: Returns the data of the RT_RCDATA resource $sName of the exe (embedded with #AutoIt3Wrapper_Res_File_Add)
;                  FindResourceW / LoadResource / LockResource / SizeofResource - the data stays in the exe image and is
;                  copied into an AutoIt binary, so nothing has to be freed.
; Return values .: binary data; "" and @error = 1 if the resource does not exist
; ===============================================================================================================================
Func _ResourceGetBytes($sName)
	Local $aModule = DllCall("kernel32.dll", "handle", "GetModuleHandleW", "ptr", 0)
	If @error Or Not IsArray($aModule) Then Return SetError(1, 0, "")
	Local $hModule = $aModule[0]
	;RT_RCDATA = 10, passed as MAKEINTRESOURCE (a number instead of a string pointer)
	Local $aRes = DllCall("kernel32.dll", "handle", "FindResourceW", "handle", $hModule, "wstr", $sName, "ptr", 10)
	If @error Or Not IsArray($aRes) Or $aRes[0] = 0 Then Return SetError(1, 0, "")
	Local $aSize = DllCall("kernel32.dll", "dword", "SizeofResource", "handle", $hModule, "handle", $aRes[0])
	If @error Or Not IsArray($aSize) Or $aSize[0] = 0 Then Return SetError(1, 0, "")
	Local $aData = DllCall("kernel32.dll", "handle", "LoadResource", "handle", $hModule, "handle", $aRes[0])
	If @error Or Not IsArray($aData) Or $aData[0] = 0 Then Return SetError(1, 0, "")
	Local $aPtr = DllCall("kernel32.dll", "ptr", "LockResource", "handle", $aData[0])
	If @error Or Not IsArray($aPtr) Or $aPtr[0] = 0 Then Return SetError(1, 0, "")
	Local $tData = DllStructCreate("byte[" & $aSize[0] & "]", $aPtr[0])
	Return DllStructGetData($tData, 1)
EndFunc   ;==>_ResourceGetBytes

; #FUNCTION# ====================================================================================================================
; Name...........: _ResourceGetImage
; Description ...: Returns the image resource $sName (JPG, PNG, ...) as GDI+ bitmap (_GDIPlus_BitmapCreateFromMemory).
;                  The caller must dispose it with _GDIPlus_ImageDispose().
; Return values .: GDI+ bitmap handle; 0 and @error = 1 if the resource does not exist or is no valid image
; ===============================================================================================================================
Func _ResourceGetImage($sName)
	Local $dBytes = _ResourceGetBytes($sName)
	If @error Or BinaryLen($dBytes) = 0 Then Return SetError(1, 0, 0)
	Local $hImage = _GDIPlus_BitmapCreateFromMemory($dBytes)
	If @error Or $hImage = 0 Then Return SetError(1, 0, 0)
	Return $hImage
EndFunc   ;==>_ResourceGetImage

; #FUNCTION# ====================================================================================================================
; Name...........: _GetResourceText
; Description ...: Reads a text resource (lines.txt, settings.ini) and detects its encoding:
;                  - BOM EF BB BF        -> UTF-8
;                  - BOM FF FE / FE FF   -> UTF-16 LE / BE
;                  - no BOM, valid UTF-8 -> UTF-8 (files saved by modern editors like VS Code, Notepad++ or the
;                                           Windows 10/11 editor; pure ASCII is valid UTF-8 as well)
;                  - otherwise           -> ANSI (code page of the system)
;                  Replaces _Resource_GetAsString(), which treats every file without BOM as ANSI, so UTF-8 files
;                  without BOM showed broken umlauts (e.g. "ZubehÃ¶r" instead of "Zubehör").
; Return values .: the text; on error "" and @error = 1 (resource not found or empty)
; ===============================================================================================================================
Func _GetResourceText($sResName)
	Local $dBytes = _ResourceGetBytes($sResName)
	If @error Or BinaryLen($dBytes) = 0 Then Return SetError(1, 0, "")

	;BinaryToString flags: 1 = ANSI, 2 = UTF-16 LE, 3 = UTF-16 BE, 4 = UTF-8
	Local $sText
	Select
		Case String(BinaryMid($dBytes, 1, 3)) = "0xEFBBBF"
			$sText = BinaryToString(BinaryMid($dBytes, 4), 4)
		Case String(BinaryMid($dBytes, 1, 2)) = "0xFFFE"
			$sText = BinaryToString(BinaryMid($dBytes, 3), 2)
		Case String(BinaryMid($dBytes, 1, 2)) = "0xFEFF"
			$sText = BinaryToString(BinaryMid($dBytes, 3), 3)
		Case Else
			;no BOM: valid UTF-8 if decoding and re-encoding returns exactly the original bytes
			;(invalid UTF-8 sequences are replaced during decoding, so the round trip would differ)
			Local $sUTF8 = BinaryToString($dBytes, 4)
			If String(StringToBinary($sUTF8, 4)) == String($dBytes) Then
				$sText = $sUTF8
			Else
				Logfile("Resource " & $sResName & " is not UTF-8, reading it as ANSI")
				$sText = BinaryToString($dBytes, 1)
			EndIf
	EndSelect
	If $sText = "" Then Return SetError(1, 0, "")
	Return $sText
EndFunc   ;==>_GetResourceText

;===============================================================================================================================
; LOGGING
;===============================================================================================================================
;Log lines are collected in a buffer and written in one go: when $LOG_BUFFER_LINES lines are collected, at the latest
;after $LOG_FLUSH_MS (Adlib) and when the script ends. When the script is not compiled, every line also goes to the
;console. Logging is only active with $b_UseLog = True ([Global] Log=1 in settings.ini of the default slide).
;(the variables are declared in the INITIALIZATION section, because Global lines at the end of the script are only
;executed after the main program)

; #FUNCTION# ====================================================================================================================
; Name ..........: Logfile
; Description ...: Writes a log line with a time stamp to $s_LogFile (buffered) and, if not compiled, to the console
; Parameters ....: $sText - text of the log line
; ===============================================================================================================================
Func Logfile($sText)
	If Not $b_UseLog And @Compiled Then Return
	Local $sLine = @MDAY & "." & @MON & "." & @YEAR & "-" & @HOUR & ":" & @MIN & ":" & @SEC & ":" & @MSEC & ": " & $sText
	If $b_UseLog Then
		If Not $g_bLogInit Then
			$g_bLogInit = True
			OnAutoItExitRegister("_Log_Flush")
			AdlibRegister("_Log_Flush", $LOG_FLUSH_MS)
		EndIf
		$g_sLogBuffer &= $sLine & @CRLF
		$g_iLogBufferCount += 1
		If $g_iLogBufferCount >= $LOG_BUFFER_LINES Then _Log_Flush()
	EndIf
	If Not @Compiled Then ConsoleWrite($sLine & @CRLF)
EndFunc   ;==>Logfile

; #FUNCTION# ====================================================================================================================
; Name ..........: _Log_Flush
; Description ...: Writes the log buffer to $s_LogFile (called by Logfile, by Adlib and when the script ends)
; Return values .: True on success, otherwise False and @error = 1 (file not writable) or 2 (flush already running)
; ===============================================================================================================================
Func _Log_Flush()
	If $g_bLogFlushing Then Return SetError(2, 0, False)
	$g_bLogFlushing = True
	Local $bOK = True
	Local $sData = $g_sLogBuffer
	If $sData <> "" Then
		;only remove the copied part - a line added in between (Adlib) is not lost
		$g_sLogBuffer = StringTrimLeft($g_sLogBuffer, StringLen($sData))
		$g_iLogBufferCount = 0
		Local $hFile = FileOpen($s_LogFile, 1 + 8 + 128) ;$FO_APPEND + $FO_CREATEPATH + $FO_UTF8
		If $hFile = -1 Then
			$bOK = False
			If Not @Compiled Then ConsoleWrite("!> Logfile: cannot write to '" & $s_LogFile & "'" & @CRLF)
		Else
			FileWrite($hFile, $sData)
			FileClose($hFile)
		EndIf
	EndIf
	$g_bLogFlushing = False
	If Not $bOK Then Return SetError(1, 0, False)
	Return True
EndFunc   ;==>_Log_Flush

; #FUNCTION# ====================================================================================================================
; Name ..........: _GetDisplayName
; Description ...: Returns the display name of the screensaver: string 1 (IDS_DESCRIPTION) of the string table of the exe,
;                  embedded from data\default\name.ini. Windows shows this string in the screensaver dialog.
; Parameters ....: $sDefault - name to use when the string does not exist (not compiled, or no name.ini)
; Return values .: the display name
; ===============================================================================================================================
Func _GetDisplayName($sDefault)
	If Not @Compiled Then Return $sDefault
	Local $hModule = DllCall("kernel32.dll", "handle", "GetModuleHandleW", "ptr", 0)
	If @error Or Not $hModule[0] Then Return $sDefault
	Local $aRet = DllCall("user32.dll", "int", "LoadStringW", "handle", $hModule[0], "uint", 1, "wstr", "", "int", 256)
	If @error Or $aRet[0] < 1 Then Return $sDefault
	Local $sName = StringStripWS($aRet[3], 3)
	If $sName = "" Then Return $sDefault
	Return $sName
EndFunc   ;==>_GetDisplayName

; #FUNCTION# ====================================================================================================================
; Name ..........: _MigrateRegKey
; Description ...: Moves the user settings from a registry key of an older program name to the current key - only when the
;                  current key has no values yet. All values are REG_SZ (see _SaveUserSettings). The old key is deleted after.
; Parameters ....: $sOldKey - registry key of the old name
;                  $sNewKey - registry key of the current name
; Return values .: number of moved values
; ===============================================================================================================================
Func _MigrateRegKey($sOldKey, $sNewKey)
	RegEnumVal($sNewKey, 1)
	If Not @error Then Return 0 ;the current key already has values
	Local $iCount = 0, $sName, $sValue
	For $i = 1 To 1000
		$sName = RegEnumVal($sOldKey, $i)
		If @error Then ExitLoop
		$sValue = RegRead($sOldKey, $sName)
		If @error Then ContinueLoop
		If RegWrite($sNewKey, $sName, "REG_SZ", $sValue) Then $iCount += 1
	Next
	If $iCount > 0 Then
		RegDelete($sOldKey)
		Logfile("User settings moved from " & $sOldKey & " to " & $sNewKey & " (" & $iCount & " values)")
	EndIf
	Return $iCount
EndFunc   ;==>_MigrateRegKey
