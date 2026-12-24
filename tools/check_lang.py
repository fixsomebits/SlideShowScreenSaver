#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# SlideShowScreenSaver - Copyright (C) 2026 Markus Debus
#
# check_lang.py - checks the language files lang/<code>.txt against the reference language lang/en.txt:
#   - missing and unknown keys
#   - number of line breaks (\n) and placeholders (%s) per text
#   - every code in $LANG_CODES of the script has a file, and every file is listed there and embedded
# Usage: python3 tools/check_lang.py        (exit code 1 if a problem was found)

import glob
import os
import re
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
LANG_DIR = os.path.join(ROOT, "lang")
SCRIPT = os.path.join(ROOT, "SlideShowScreenSaver.au3")


def load(path):
    data = {}
    with open(path, encoding="utf-8-sig") as f:
        for no, line in enumerate(f, 1):
            line = line.rstrip("\r\n")
            if not line.strip() or line.startswith(("#", ";")):
                continue
            if "=" not in line:
                print(f"{os.path.basename(path)}:{no}: line without '='")
                continue
            key, value = line.split("=", 1)
            data[key.strip()] = value
    return data


def main():
    problems = 0
    ref = load(os.path.join(LANG_DIR, "en.txt"))
    files = sorted(glob.glob(os.path.join(LANG_DIR, "*.txt")))
    codes = [os.path.splitext(os.path.basename(f))[0] for f in files]
    for path, code in zip(files, codes):
        lang = load(path)
        for key in ref:
            if key not in lang:
                print(f"{code}: missing key {key} (English text is used)")
                problems += 1
                continue
            for mark in ("\\n", "%s"):
                if lang[key].count(mark) != ref[key].count(mark):
                    print(f"{code}: {key}: {lang[key].count(mark)} x {mark}, English has {ref[key].count(mark)}")
                    problems += 1
        for key in lang:
            if key not in ref:
                print(f"{code}: unknown key {key}")
                problems += 1

    script = open(SCRIPT, encoding="utf-8-sig").read()
    m = re.search(r"Global Const \$LANG_CODES\[\d+\] = \[([^\]]*)\]", script)
    listed = re.findall(r'"([a-z]{2})"', m.group(1)) if m else []
    embedded = re.findall(r"#AutoIt3Wrapper_Res_File_Add=lang\\([a-z]{2})\.txt, RT_RCDATA, LANG_([A-Z]{2}), 0", script)
    for code in codes:
        if code not in listed:
            print(f"{code}: not listed in $LANG_CODES")
            problems += 1
        if (code, code.upper()) not in embedded:
            print(f"{code}: no #AutoIt3Wrapper_Res_File_Add line")
            problems += 1
    for code in listed:
        if code not in codes:
            print(f"{code}: listed in $LANG_CODES, but lang/{code}.txt does not exist")
            problems += 1

    print(f"{len(codes)} language files, {len(ref)} keys, {problems} problem(s)")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
