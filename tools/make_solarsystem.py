#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# SlideShowScreenSaver - Copyright (C) 2026 Markus Debus
#
# make_solarsystem.py - creates the pictures of the slide set data_solarsystem:
#   data_solarsystem/default/background.jpg   1920x1080 starry sky (used by all slides)
#   data_solarsystem/default/picture.jpg      700x700 overview of the solar system
#   data_solarsystem/slideN/picture.jpg       700x700 Sun, planets, Moon and Pluto (slide1 uses the default picture)
#
# All pictures are computer generated (no photos). Every picture is cut out of the background at the place where the
# screensaver draws it (picturecenterx/y = 1450/450, frame 700x700 in settings.ini), so the edge of the picture is
# invisible. The coastlines of the Earth come from the land mask of the Python package global-land-mask (MIT license,
# based on the GLOBE elevation data of NOAA, public domain).
#
# Requirements: Python 3, numpy, opencv-python (cv2), Pillow, global-land-mask
#   pip install numpy opencv-python pillow global-land-mask
# Usage: python3 tools/make_solarsystem.py [output folder]     (default: data_solarsystem next to the tools folder)
#
# The texts (lines.txt), settings.ini, name.ini and variant.txt of the slide set are normal files in the slide set
# folder and are not created by this script.

import math
import os
import sys

import cv2
import numpy as np
from PIL import Image

W, H = 1920, 1080                 # design canvas of the screensaver
PIC = 700                         # picture size (maxpicturewidth / maxpictureheight)
PIC_X, PIC_Y = 1450 - PIC // 2, 450 - PIC // 2   # top left corner of the picture on the canvas
SS = 2                            # supersampling of the pictures (antialiasing)
TW, TH = 2048, 1024               # size of the equirectangular surface maps
LIGHT = np.array([-0.62, 0.36, 0.70], np.float32)
LIGHT /= np.linalg.norm(LIGHT)    # direction to the Sun for all planets (upper left, in front)

rng = np.random.default_rng(20261224)


# ---------------------------------------------------------------------------------------------------------------------
# noise helpers
# ---------------------------------------------------------------------------------------------------------------------
def fbm(h, w, base=4, octaves=6, persistence=0.5, aspect=1.0):
    """Fractal value noise 0..1 of size h x w. aspect > 1 stretches the noise horizontally (bands)."""
    out = np.zeros((h, w), np.float32)
    amp, total = 1.0, 0.0
    for o in range(octaves):
        gy = max(2, int(base * 2 ** o))
        gx = max(2, int(base * 2 ** o * w / h / aspect))
        grid = rng.random((gy + 3, gx + 3)).astype(np.float32)
        up = cv2.resize(grid, (int(w * (gx + 3) / gx), int(h * (gy + 3) / gy)), interpolation=cv2.INTER_CUBIC)
        out += amp * up[:h, :w]
        total += amp
        amp *= persistence
    out /= total
    out -= out.min()
    out /= max(out.max(), 1e-6)
    return out


def smoothstep(e0, e1, x):
    t = np.clip((x - e0) / (e1 - e0), 0.0, 1.0)
    return t * t * (3 - 2 * t)


def lerp(a, b, t):
    t = np.asarray(t, np.float32)
    if t.ndim == 2:
        t = t[..., None]
    return a + (b - a) * t


def col(*rgb):
    return np.array(rgb, np.float32)


def latlon_grid():
    """Latitude and longitude (radians) of every pixel of a surface map."""
    lat = (0.5 - (np.arange(TH, dtype=np.float32) + 0.5) / TH) * math.pi
    lon = ((np.arange(TW, dtype=np.float32) + 0.5) / TW - 0.5) * 2 * math.pi
    return np.meshgrid(lon, lat)


# ---------------------------------------------------------------------------------------------------------------------
# sphere rendering
# ---------------------------------------------------------------------------------------------------------------------
class Sphere:
    """Orthographic view of a sphere with radius r (pixels) and center cx/cy in an n x n image."""

    def __init__(self, n, r, cx, cy, roll=0.0, pitch=0.0, lon0=0.0):
        y, x = np.mgrid[0:n, 0:n].astype(np.float32)
        self.u = (x + 0.5 - cx) / r
        self.v = (cy - (y + 0.5)) / r
        self.d2 = self.u ** 2 + self.v ** 2
        self.dist = np.sqrt(self.d2)
        self.inside = self.d2 <= 1.0
        self.z = np.sqrt(np.clip(1 - self.d2, 0, 1))
        # rotate the view into the planet coordinates: roll (axial tilt in the picture), pitch (north pole tipped
        # towards the viewer), lon0 (longitude in the center)
        ca, sa = math.cos(roll), math.sin(roll)
        X = self.u * ca + self.v * sa
        Y = -self.u * sa + self.v * ca
        cb, sb = math.cos(pitch), math.sin(pitch)
        Y2 = Y * cb + self.z * sb
        Z2 = -Y * sb + self.z * cb
        self.lat = np.arcsin(np.clip(Y2, -1, 1))
        self.lon = np.arctan2(X, Z2) + lon0
        self.lon = (self.lon + math.pi) % (2 * math.pi) - math.pi
        self.n, self.r = n, r

    def sample(self, tex):
        mx = ((self.lon / (2 * math.pi) + 0.5) * TW - 0.5).astype(np.float32)
        my = ((0.5 - self.lat / math.pi) * TH - 0.5).astype(np.float32)
        return cv2.remap(tex, mx, my, cv2.INTER_LINEAR, borderMode=cv2.BORDER_WRAP)

    def lambert(self, bump=None, bump_strength=0.0):
        nx, ny, nz = self.u, self.v, self.z
        if bump is not None:
            gy, gx = np.gradient(bump)
            k = bump_strength * self.r / 300.0
            nx = nx - k * gx
            ny = ny + k * gy
            ln = np.sqrt(nx * nx + ny * ny + nz * nz) + 1e-6
            nx, ny, nz = nx / ln, ny / ln, nz / ln
        return np.clip(nx * LIGHT[0] + ny * LIGHT[1] + nz * LIGHT[2], 0, 1)

    def sun_side(self):
        """0..1: how much a point near the limb faces the light (for rims and halos)."""
        d = np.maximum(self.dist, 1e-6)
        lx, ly = LIGHT[0], LIGHT[1]
        ll = math.hypot(lx, ly)
        return np.clip((self.u / d * lx + self.v / d * ly) / ll * 0.5 + 0.5, 0, 1)


def downsample(img):
    return cv2.resize(img, (img.shape[1] // SS, img.shape[0] // SS), interpolation=cv2.INTER_AREA)


def composite(bg, color, alpha, glow=None):
    """bg float 0..1 (PIC x PIC x 3); color/alpha/glow in supersampled size."""
    color = downsample(color)
    alpha = downsample(alpha.astype(np.float32))[..., None]
    out = bg * (1 - alpha) + color * alpha
    if glow is not None:
        # glows fade out towards the edge of the picture, so the picture edge stays invisible on the background
        e = np.minimum.outer(np.minimum(np.arange(PIC), PIC - 1 - np.arange(PIC)),
                             np.minimum(np.arange(PIC), PIC - 1 - np.arange(PIC))).astype(np.float32)
        out = out + downsample(glow) * smoothstep(2, 60, e)[..., None]
    return np.clip(out, 0, 1)


def halo(sp, color, width, strength, rim_power=3.0):
    """Atmosphere: glow outside the limb and a bright rim inside, stronger on the lit side."""
    side = sp.sun_side() ** 1.5
    outside = np.where(sp.inside, 0, np.exp(-(sp.dist - 1) / width)) * strength * side
    rim = np.where(sp.inside, (1 - sp.z) ** rim_power, 0) * strength * 0.9 * (0.25 + 0.75 * side)
    return (outside[..., None] + rim[..., None]) * color


# ---------------------------------------------------------------------------------------------------------------------
# craters (height map in the surface map)
# ---------------------------------------------------------------------------------------------------------------------
def add_craters(height, albedo, count, rmin, rmax, lat_limit=70, darken=0.0, rays=()):
    lon, lat = latlon_grid()
    for i in range(count + len(rays)):
        if i < len(rays):
            clat, clon, rad = rays[i]
        else:
            # power law: many small, few large craters
            rad = rmin * (rmax / rmin) ** (rng.random() ** 2.2)
            clat = rng.uniform(-lat_limit, lat_limit)
            clon = rng.uniform(-150, 150)
        cy = int((0.5 - clat / 180) * TH)
        cx = int((clon / 360 + 0.5) * TW)
        rpx = rad / 360 * TW                            # radius in map pixels (horizontally at the equator)
        stretch = 1 / max(math.cos(math.radians(clat)), 0.2)
        reach = 6.0 if i < len(rays) else 1.6
        ry, rx = int(rpx * reach) + 2, int(rpx * reach * stretch) + 2
        y0, y1 = max(cy - ry, 0), min(cy + ry, TH)
        x0, x1 = max(cx - rx, 0), min(cx + rx, TW)
        if y1 <= y0 or x1 <= x0:
            continue
        yy, xx = np.mgrid[y0:y1, x0:x1].astype(np.float32)
        d = np.sqrt(((xx - cx) / stretch) ** 2 + (yy - cy) ** 2) / rpx
        bowl = np.where(d < 1, -(1 - d * d) ** 2, 0)
        rim = 0.22 * np.exp(-((d - 0.97) / 0.30) ** 2)
        height[y0:y1, x0:x1] += (bowl + rim) * rad ** 0.8 * 0.45
        if darken:
            albedo[y0:y1, x0:x1] *= (1 - darken * np.clip(1 - d, 0, 1))[..., None]
        if i < len(rays):
            # bright ray crater: bright floor and long thin rays
            ang = np.arctan2(yy - cy, (xx - cx) / stretch)
            ray = np.clip(np.cos(ang * 7 + 1.3) ** 160 + np.cos(ang * 11 + 0.4) ** 220, 0, 1)
            bright = np.exp(-d / 4.0) * ray * 0.06 + np.exp(-(d / 1.6) ** 2) * 0.10
            albedo[y0:y1, x0:x1] += bright[..., None]


# ---------------------------------------------------------------------------------------------------------------------
# background
# ---------------------------------------------------------------------------------------------------------------------
def make_background():
    y, x = np.mgrid[0:H, 0:W].astype(np.float32)
    top, bottom = col(0.020, 0.028, 0.070), col(0.035, 0.050, 0.120)
    img = lerp(top, bottom, (y / H))

    # nebula clouds - mostly on the right and at the top, faint behind the text
    text_area = smoothstep(1250, 1000, x) * smoothstep(150, 260, y) * smoothstep(780, 680, y)
    calm = 1 - 0.75 * text_area
    n1 = fbm(H, W, base=2, octaves=7, persistence=0.55) ** 2.6
    n2 = fbm(H, W, base=3, octaves=7, persistence=0.55) ** 3.0
    img += n1[..., None] * col(0.30, 0.10, 0.40) * 0.55 * calm[..., None]
    img += n2[..., None] * col(0.04, 0.22, 0.34) * 0.60 * calm[..., None]

    # faint Milky Way band from the lower left to the upper right
    t = (x - 0.0) * 0.38 + (y - 1080) * 0.92           # distance to the band (rotated coordinates)
    band = np.exp(-((t + 700) / 260) ** 2) * (0.35 + 0.65 * fbm(H, W, base=6, octaves=6))
    img += band[..., None] * col(0.10, 0.10, 0.14) * calm[..., None]

    # stars
    def stamp(sx, sy, sigma, c):
        r = int(sigma * 4) + 2
        x0, x1 = max(int(sx) - r, 0), min(int(sx) + r + 1, W)
        y0, y1 = max(int(sy) - r, 0), min(int(sy) + r + 1, H)
        if x1 <= x0 or y1 <= y0:
            return
        yy, xx = np.mgrid[y0:y1, x0:x1].astype(np.float32)
        g = np.exp(-((xx - sx) ** 2 + (yy - sy) ** 2) / (2 * sigma * sigma))
        img[y0:y1, x0:x1] += g[..., None] * c

    tints = [col(0.80, 0.86, 1.00), col(1.00, 1.00, 1.00), col(1.00, 0.93, 0.80), col(1.00, 0.84, 0.70)]
    for i in range(2600):
        sx, sy = rng.uniform(0, W), rng.uniform(0, H)
        # more stars in the Milky Way band
        tb = sx * 0.38 + (sy - 1080) * 0.92
        if rng.random() > 0.35 + 0.65 * math.exp(-((tb + 700) / 300) ** 2) and i % 3:
            continue
        b = rng.random() ** 3.5 * 0.9 + 0.05
        stamp(sx, sy, 0.55 + rng.random() * 0.25, tints[rng.integers(0, 4)] * b)

    # a few bright stars with a soft glow and fine spikes - not behind the text and not on the edge of the picture
    placed = 0
    while placed < 22:
        sx, sy = rng.uniform(20, W - 20), rng.uniform(20, 880)
        if 60 < sx < 1150 and 170 < sy < 760:
            continue
        if (abs(sx - PIC_X) < 14 or abs(sx - PIC_X - PIC) < 14) and PIC_Y - 14 < sy < PIC_Y + PIC + 14:
            continue
        if (abs(sy - PIC_Y) < 14 or abs(sy - PIC_Y - PIC) < 14) and PIC_X - 14 < sx < PIC_X + PIC + 14:
            continue
        c = tints[rng.integers(0, 4)]
        b = 0.6 + rng.random() * 0.4
        stamp(sx, sy, 1.1, c * b)
        stamp(sx, sy, 4.0, c * b * 0.10)
        for dx, dy in ((1, 0), (0, 1)):
            for k in range(-22, 23):
                if k:
                    f = (1 - abs(k) / 23) ** 2 * 0.08 * b
                    xx, yy = int(sx + dx * k), int(sy + dy * k)
                    if 0 <= xx < W and 0 <= yy < H:
                        img[yy, xx] += c * f
        placed += 1

    # horizon of a big dark planet at the bottom with a thin, glowing atmosphere
    R = 2780.0
    pcx, pcy = 960.0, 1080 + 2600.0
    d = np.sqrt((x - pcx) ** 2 + (y - pcy) ** 2)
    inside = smoothstep(R + 1.2, R - 1.2, d)
    depth = np.clip((R - d) / 180, 0, 1)
    surface = lerp(col(0.020, 0.040, 0.080), col(0.004, 0.008, 0.020), depth)
    img = img * (1 - inside[..., None]) + surface * inside[..., None]
    across = np.exp(-((x - 960) / 900) ** 2)            # brightest in the middle, fading to the sides
    rim = np.exp(-((d - R) / 2.2) ** 2) * (0.35 + 0.65 * across)
    glow = np.exp(-np.clip(d - R, 0, None) / 28) * (d > R - 2) * across * 0.30
    inner = np.exp(-np.clip(R - d, 0, None) / 40) * inside * across * 0.18
    img += rim[..., None] * col(0.45, 0.75, 1.00) + glow[..., None] * col(0.20, 0.45, 0.95) + \
        inner[..., None] * col(0.10, 0.30, 0.70)
    # sunrise at the top of the horizon
    sun = np.exp(-(((x - 960) / 160) ** 2 + ((y - (pcy - R)) / 14) ** 2))
    img += sun[..., None] * col(1.0, 0.85, 0.6) * 0.45

    # slight vignette
    vig = 1 - 0.28 * (((x - W / 2) / (W / 2)) ** 2 + ((y - H / 2) / (H / 2)) ** 2) / 2
    img *= vig[..., None]
    return np.clip(img, 0, 1)


# ---------------------------------------------------------------------------------------------------------------------
# planets - each function returns the picture (PIC x PIC x 3, float) on the given background crop
# ---------------------------------------------------------------------------------------------------------------------
N = PIC * SS
C = N / 2


def planet(bg, tex, r, roll=0.0, pitch=0.0, lon0=0.0, bump=None, bump_strength=0.0, atmo=None, limb=0.0,
           ambient=0.015, extra=None):
    sp = Sphere(N, r * SS, C, C, roll, pitch, lon0)
    albedo = sp.sample(tex)
    b = sp.sample(bump) if bump is not None else None
    light = sp.lambert(b, bump_strength)
    shade = light ** 0.85 + ambient
    if limb:
        shade *= 0.35 + 0.65 * sp.z ** limb              # limb darkening of the gas giants
    color = albedo * shade[..., None]
    if extra is not None:
        color = extra(sp, color, light)
    glow = halo(sp, *atmo) if atmo else None
    return composite(bg, color, sp.inside, glow)


def tex_mercury():
    lon, lat = latlon_grid()
    base = lerp(col(0.44, 0.40, 0.36), col(0.68, 0.63, 0.57), fbm(TH, TW, base=3, octaves=7))
    base *= (0.88 + 0.24 * fbm(TH, TW, base=12, octaves=4))[..., None]
    height = fbm(TH, TW, base=8, octaves=6) * 2.0
    add_craters(height, base, 900, 0.35, 7.0, darken=0.04, rays=((12, -18, 2.4), (-35, 28, 1.8)))
    return np.clip(base, 0, 1), cv2.GaussianBlur(height, (0, 0), 1.2)


def tex_venus():
    lon, lat = latlon_grid()
    n = fbm(TH, TW, base=3, octaves=6, aspect=2.5)
    swirl = np.sin(lat * 6 + n * 5 + np.abs(lon) * 0.8) * 0.5 + 0.5
    t = 0.55 * n + 0.45 * swirl
    return lerp(col(0.80, 0.68, 0.46), col(0.98, 0.92, 0.76), t)


def tex_earth():
    from global_land_mask import globe
    lon, lat = latlon_grid()
    latd, lond = np.degrees(lat), np.degrees(lon)
    land = globe.is_land(latd, lond).astype(np.float32)
    land = cv2.GaussianBlur(land, (0, 0), 0.8)
    n = fbm(TH, TW, base=6, octaves=7)
    alat = np.abs(latd)
    # vegetation, dry areas (around 15-35 degrees, plus noise) and tundra
    dry = np.exp(-((alat - 24) / 11) ** 2) * (0.55 + 0.9 * n)
    veg = lerp(col(0.13, 0.33, 0.12), col(0.30, 0.42, 0.18), n)
    desert = lerp(col(0.72, 0.60, 0.40), col(0.85, 0.72, 0.50), n)
    tundra = col(0.42, 0.40, 0.33)
    landcol = lerp(veg, desert, np.clip(dry, 0, 1))
    landcol = lerp(landcol, tundra, smoothstep(55, 68, alat))
    ocean = lerp(col(0.02, 0.09, 0.30), col(0.04, 0.20, 0.45), fbm(TH, TW, base=4, octaves=5))
    surf = lerp(ocean, landcol, land)
    # ice: Antarctica, Greenland, Arctic sea ice
    ice = np.clip(smoothstep(-62, -70, latd) + smoothstep(76, 82, latd) +
                  land * smoothstep(58, 64, latd) * smoothstep(-80, -70, lond) * smoothstep(-8, -18, lond), 0, 1)
    surf = lerp(surf, col(0.93, 0.95, 0.98), ice)
    # clouds: swirly bands, more in the mid latitudes and along the equator
    c = fbm(TH, TW, base=5, octaves=7, aspect=1.6)
    warp = fbm(TH, TW, base=3, octaves=4)
    c = np.roll(c, 0, axis=1)
    belt = 0.45 + 0.35 * np.exp(-((alat - 55) / 14) ** 2) + 0.25 * np.exp(-(alat / 8) ** 2)
    clouds = smoothstep(0.52, 0.78, c * 0.75 + warp * 0.35) * belt
    return surf, np.clip(clouds, 0, 1), land


def render_earth(bg):
    surf, clouds, land = tex_earth()
    sp = Sphere(N, 270 * SS, C, C, roll=math.radians(-12), pitch=math.radians(18), lon0=math.radians(12))
    albedo = sp.sample(surf)
    cl = sp.sample(clouds)
    ld = sp.sample(land)
    light = sp.lambert()
    shade = light ** 0.8 + 0.01
    # sunlight glint on the oceans
    hx, hy, hz = LIGHT[0], LIGHT[1], LIGHT[2] + 1.0
    hl = math.sqrt(hx * hx + hy * hy + hz * hz)
    spec = np.clip((sp.u * hx + sp.v * hy + sp.z * hz) / hl, 0, 1) ** 60 * (1 - ld) * (1 - cl) * 0.55
    color = albedo * (1 - cl[..., None]) + col(0.97, 0.97, 1.0) * cl[..., None]
    color = color * shade[..., None] + spec[..., None] * col(1.0, 0.95, 0.85)
    # blue haze towards the limb
    haze = (1 - sp.z) ** 2.5 * light
    color = color + haze[..., None] * col(0.20, 0.40, 0.85) * 0.55
    glow = halo(sp, col(0.30, 0.55, 1.00), 0.045, 0.85, 3.0)
    return composite(bg, color, sp.inside, glow)


def tex_moon():
    lon, lat = latlon_grid()
    latd, lond = np.degrees(lat), np.degrees(lon)
    high = lerp(col(0.58, 0.57, 0.55), col(0.78, 0.77, 0.75), fbm(TH, TW, base=4, octaves=7))
    # the dark maria of the near side (approximate positions: lat, lon, radius in degrees)
    maria = [(33, -16, 17), (28, 17, 9), (8, 31, 11), (17, 59, 7), (-7, 51, 8), (-21, -17, 10), (18, -55, 20),
             (-5, -38, 14), (36, -45, 12), (55, 0, 9), (55, 20, 7), (-24, -39, 6), (-15, 35, 5), (13, 4, 5),
             (-12, 0, 5)]
    m = np.zeros((TH, TW), np.float32)
    wlat = latd + (fbm(TH, TW, base=5, octaves=5) - 0.5) * 14
    wlon = lond + (fbm(TH, TW, base=5, octaves=5) - 0.5) * 14
    for mlat, mlon, mr in maria:
        dd = np.sqrt(((wlon - mlon) * np.cos(np.radians(mlat))) ** 2 + (wlat - mlat) ** 2) / (mr * 0.95)
        m = m + np.exp(-dd ** 2)
    m = smoothstep(0.50, 0.85, m * (0.75 + 0.5 * fbm(TH, TW, base=12, octaves=6)))
    m = cv2.GaussianBlur(m, (0, 0), 3)
    base = lerp(high, col(0.40, 0.40, 0.40) * (0.9 + 0.2 * fbm(TH, TW, base=8, octaves=4))[..., None], m * 0.9)
    height = fbm(TH, TW, base=8, octaves=6) * 1.5 * (1 - 0.6 * m)
    add_craters(height, base, 650, 0.3, 5.0, rays=((-43, -11, 2.0), (10, -20, 2.2), (8, -38, 1.3)))
    return np.clip(base, 0, 1), cv2.GaussianBlur(height, (0, 0), 1.2)


def tex_mars():
    lon, lat = latlon_grid()
    latd, lond = np.degrees(lat), np.degrees(lon)
    n = fbm(TH, TW, base=3, octaves=7)
    dark = smoothstep(0.50, 0.70, n * 0.8 + fbm(TH, TW, base=6, octaves=5) * 0.4) * \
        (0.4 + 0.6 * np.exp(-((latd + 10) / 30) ** 2))
    base = lerp(col(0.78, 0.40, 0.20), col(0.88, 0.55, 0.32), fbm(TH, TW, base=5, octaves=6))
    base = lerp(base, col(0.42, 0.22, 0.13), dark)
    # Valles Marineris: a long dark canyon south of the equator
    wig = (fbm(TH, TW, base=12, octaves=4) - 0.5) * 3
    vm = np.exp(-((latd + 8 + (lond + 60) * 0.12 + wig) / 2.2) ** 2) * smoothstep(-95, -75, lond) * \
        smoothstep(-25, -45, lond) * (0.4 + 0.6 * fbm(TH, TW, base=16, octaves=3))
    base = lerp(base, col(0.50, 0.27, 0.15), np.clip(vm, 0, 1) * 0.35)
    cap = smoothstep(72, 78, latd + 4 * fbm(TH, TW, base=8, octaves=3)) + smoothstep(-80, -84, latd)
    base = lerp(base, col(0.96, 0.95, 0.94), np.clip(cap, 0, 1))
    height = fbm(TH, TW, base=6, octaves=6) * 2.0 - vm * 1.5
    add_craters(height, base, 160, 0.6, 4.0)
    return np.clip(base, 0, 1), height


def band_texture(stops, turb=0.08, streak=0.15, aspect=9.0, seed_base=3):
    """Gas giant: colour bands along the latitude, distorted by turbulence."""
    lon, lat = latlon_grid()
    latd = np.degrees(lat)
    warp = (fbm(TH, TW, base=seed_base, octaves=6, aspect=aspect) - 0.5) * 2
    lw = latd + warp * turb * 90
    lats = np.array([s[0] for s in stops], np.float32)
    cols = np.array([s[1] for s in stops], np.float32)
    tex = np.zeros((TH, TW, 3), np.float32)
    for k in range(3):
        tex[..., k] = np.interp(lw.ravel(), lats, cols[:, k]).reshape(TH, TW)
    tex *= (1 - streak / 2 + streak * fbm(TH, TW, base=6, octaves=6, aspect=aspect * 1.5))[..., None]
    return tex, lon, lat


def tex_jupiter():
    stops = [(-90, (0.55, 0.50, 0.46)), (-60, (0.70, 0.62, 0.52)), (-45, (0.80, 0.70, 0.56)), (-35, (0.66, 0.50, 0.38)),
             (-27, (0.90, 0.84, 0.72)), (-18, (0.62, 0.44, 0.32)), (-8, (0.86, 0.80, 0.70)), (0, (0.95, 0.90, 0.80)),
             (7, (0.88, 0.80, 0.66)), (13, (0.58, 0.42, 0.30)), (20, (0.70, 0.54, 0.40)), (26, (0.93, 0.88, 0.78)),
             (33, (0.70, 0.56, 0.42)), (42, (0.86, 0.78, 0.64)), (55, (0.70, 0.62, 0.52)), (90, (0.55, 0.50, 0.46))]
    tex, lon, lat = band_texture(stops, turb=0.05, streak=0.30, aspect=7.0)
    latd, lond = np.degrees(lat), np.degrees(lon)
    # Great Red Spot (lat -22, lon +18) with a pale ring around it
    e = np.sqrt(((lond - 18) / 13) ** 2 + ((latd + 22) / 6.5) ** 2)
    spot = smoothstep(1.0, 0.55, e)
    ring = np.exp(-((e - 1.08) / 0.12) ** 2)
    tex = lerp(tex, col(0.80, 0.40, 0.26) * (0.9 + 0.2 * fbm(TH, TW, base=20, octaves=3))[..., None], spot)
    tex = lerp(tex, col(0.95, 0.90, 0.82), ring * 0.6)
    return np.clip(tex, 0, 1)


def tex_saturn():
    stops = [(-90, (0.62, 0.60, 0.55)), (-60, (0.78, 0.70, 0.52)), (-40, (0.86, 0.76, 0.54)), (-25, (0.80, 0.68, 0.46)),
             (-10, (0.92, 0.84, 0.62)), (0, (0.95, 0.88, 0.68)), (10, (0.90, 0.81, 0.58)), (22, (0.82, 0.71, 0.48)),
             (35, (0.90, 0.81, 0.60)), (50, (0.80, 0.72, 0.54)), (70, (0.70, 0.66, 0.58)), (90, (0.60, 0.62, 0.62))]
    tex, _, _ = band_texture(stops, turb=0.02, streak=0.10, aspect=12.0)
    return tex


def tex_uranus():
    stops = [(-90, (0.62, 0.86, 0.88)), (-30, (0.58, 0.82, 0.86)), (0, (0.55, 0.80, 0.85)), (30, (0.60, 0.84, 0.87)),
             (90, (0.70, 0.90, 0.90))]
    tex, _, _ = band_texture(stops, turb=0.01, streak=0.05, aspect=12.0)
    return tex


def tex_neptune():
    stops = [(-90, (0.20, 0.32, 0.70)), (-50, (0.25, 0.42, 0.85)), (-30, (0.20, 0.36, 0.80)), (-10, (0.27, 0.46, 0.90)),
             (10, (0.24, 0.42, 0.86)), (40, (0.22, 0.38, 0.82)), (90, (0.18, 0.30, 0.68))]
    tex, lon, lat = band_texture(stops, turb=0.02, streak=0.12, aspect=10.0)
    latd, lond = np.degrees(lat), np.degrees(lon)
    e = np.sqrt(((lond - 8) / 12) ** 2 + ((latd + 20) / 6) ** 2)
    tex = lerp(tex, col(0.10, 0.17, 0.45), smoothstep(1.0, 0.6, e))
    streaks = np.exp(-((latd + 13) / 2.6) ** 2) * smoothstep(-15, 0, lond) * smoothstep(40, 20, lond) + \
        np.exp(-((latd - 25) / 2.2) ** 2) * smoothstep(-40, -20, lond) * smoothstep(30, 5, lond) * 0.8
    broken = smoothstep(0.45, 0.8, fbm(TH, TW, base=10, octaves=5, aspect=4))
    tex = lerp(tex, col(0.85, 0.90, 1.0), np.clip(streaks * broken * 1.3, 0, 0.85))
    return np.clip(tex, 0, 1)


def tex_pluto():
    lon, lat = latlon_grid()
    latd, lond = np.degrees(lat), np.degrees(lon)
    base = lerp(col(0.55, 0.45, 0.38), col(0.80, 0.70, 0.60), fbm(TH, TW, base=4, octaves=7))
    # heart (Tombaugh Regio): two lobes and a point, centered on lat +15, lon +5
    hx = (lond - 5) / 22 + (fbm(TH, TW, base=8, octaves=4) - 0.5) * 0.12
    hy = (latd - 14) / 20 + (fbm(TH, TW, base=8, octaves=4) - 0.5) * 0.12
    heart = (hx ** 2 + hy ** 2 - 1) ** 3 - hx ** 2 * hy ** 3        # classic heart curve (<0 = inside)
    inside = smoothstep(0.02, -0.02, heart)
    inside = cv2.GaussianBlur(inside, (0, 0), 2.0)
    base = lerp(base, col(0.92, 0.88, 0.82) * (0.95 + 0.1 * fbm(TH, TW, base=14, octaves=3))[..., None], inside)
    # dark reddish region along the equator, west of the heart (Cthulhu)
    cth = np.exp(-(((lond + 52) / 30) ** 2 + ((latd + 4) / 9) ** 2) ** 1.5)
    cth = smoothstep(0.25, 0.70, cth * (0.4 + 1.2 * fbm(TH, TW, base=7, octaves=6)))
    base = lerp(base, col(0.33, 0.20, 0.15), cth * 0.85)
    height = fbm(TH, TW, base=8, octaves=6) * 1.2 * (1 - inside)
    add_craters(height, base, 120, 0.6, 3.5, lat_limit=60)
    return np.clip(base, 0, 1), height


def render_sun(bg):
    sp = Sphere(N, 230 * SS, C, C)
    mu = sp.z
    gran = fbm(N, N, base=110, octaves=3, persistence=0.6)
    spots = np.zeros((N, N), np.float32)
    for (su, sv, sr) in ((-0.25, 0.18, 0.045), (-0.18, 0.22, 0.025), (0.30, -0.12, 0.035), (0.38, -0.08, 0.02)):
        dd = np.sqrt((sp.u - su) ** 2 + (sp.v - sv) ** 2) / sr
        spots = np.maximum(spots, smoothstep(1.6, 0.6, dd) * 0.55 + smoothstep(0.8, 0.3, dd) * 0.4)
    limb = 0.38 + 0.62 * mu ** 0.55
    surf = lerp(col(0.98, 0.42, 0.05), col(1.00, 0.84, 0.42), mu ** 0.6)
    surf = surf * (limb * (0.94 + 0.10 * gran) * (1 - spots))[..., None]
    surf = np.minimum(surf * 1.04, 1.0)
    # corona and glow
    out = np.clip(sp.dist - 1, 0, None)
    ang = np.arctan2(sp.v, sp.u)
    rays = 0.75 + 0.25 * np.cos(ang * 14 + 0.5) * np.cos(ang * 5 + 2.1)
    corona = (np.exp(-out / 0.06) * 0.85 + np.exp(-out / 0.25) * 0.35 * rays) * (~sp.inside)
    glow = corona[..., None] * col(1.0, 0.62, 0.22)
    return composite(bg, surf, sp.inside, glow)


def render_saturn(bg):
    tex = tex_saturn()
    r = 138 * SS
    roll, tilt = math.radians(-16), math.radians(24)        # tilt of the ring plane towards the viewer
    sp = Sphere(N, r, C, C, roll=roll, pitch=tilt)
    albedo = sp.sample(tex)
    light = sp.lambert()
    shade = (light ** 0.85 + 0.015) * (0.35 + 0.65 * sp.z ** 0.4)
    # ring plane: normal of the ring plane in view coordinates (planet axis)
    ca, sa = math.cos(roll), math.sin(roll)
    cb, sb = math.cos(tilt), math.sin(tilt)
    axis = np.array([-sa * cb, ca * cb, sb], np.float32)    # planet north axis in view coordinates (x, y, z)

    def ring_profile(rr):
        a = np.zeros_like(rr)
        a += smoothstep(1.24, 1.30, rr) * smoothstep(1.53, 1.50, rr) * 0.22            # C ring (faint)
        a += smoothstep(1.52, 1.56, rr) * smoothstep(1.95, 1.93, rr) * (0.80 + 0.15 * np.sin(rr * 90))  # B ring
        a += smoothstep(2.02, 2.04, rr) * smoothstep(2.27, 2.25, rr) * 0.60           # A ring
        a *= 1 - 0.85 * np.exp(-((rr - 2.215) / 0.006) ** 2)                            # Encke gap
        return np.clip(a, 0, 1)

    # ring point seen at pixel (u, v): intersection of the view ray with the ring plane
    nz = axis[2]
    t = -(sp.u * axis[0] + sp.v * axis[1]) / nz
    px, py, pz = sp.u, sp.v, t
    rr = np.sqrt(px ** 2 + py ** 2 + pz ** 2)
    ra = ring_profile(rr)
    ring_front = ra * ((pz > sp.z) | (~sp.inside))          # in front of the planet, or where there is no planet
    ringcol = lerp(col(0.62, 0.56, 0.46), col(0.92, 0.85, 0.70), smoothstep(1.5, 2.2, rr))
    # shadow of the planet on the rings: ray from the ring point towards the Sun hits the sphere?
    bdot = px * LIGHT[0] + py * LIGHT[1] + pz * LIGHT[2]
    cdist = rr ** 2 - bdot ** 2
    in_shadow = (bdot < 0) & (cdist < 1.0)
    ring_light = np.where(in_shadow, 0.08, 0.9 + 0.1 * abs(float(np.dot(axis, LIGHT))))
    # shadow of the rings on the planet: from a surface point towards the Sun, crossing the ring plane
    sx, sy, sz = sp.u, sp.v, sp.z
    denom = LIGHT[0] * axis[0] + LIGHT[1] * axis[1] + LIGHT[2] * axis[2]
    s = -(sx * axis[0] + sy * axis[1] + sz * axis[2]) / denom
    qx, qy, qz = sx + s * LIGHT[0], sy + s * LIGHT[1], sz + s * LIGHT[2]
    rshadow = np.where((s > 0) & sp.inside, ring_profile(np.sqrt(qx ** 2 + qy ** 2 + qz ** 2)), 0)
    pcolor = albedo * (shade * (1 - 0.75 * rshadow))[..., None]
    color = pcolor * sp.inside[..., None]
    alpha = sp.inside.astype(np.float32)
    rc = ringcol * ring_light[..., None]
    color = color * (1 - ring_front[..., None]) + rc * ring_front[..., None]
    alpha = np.clip(alpha + ring_front * (1 - alpha), 0, 1)
    color = np.where(alpha[..., None] > 0, color / np.maximum(alpha[..., None], 1e-6), 0)
    return composite(bg, color, alpha)


def render_overview(bg):
    """Overview: the Sun in the middle, tilted orbits and small planets."""
    img = np.zeros((N, N, 3), np.float32)
    alpha = np.zeros((N, N), np.float32)
    y, x = np.mgrid[0:N, 0:N].astype(np.float32)
    cx, cy = C, C
    tilt = 0.34                                              # height/width of the orbit ellipses
    rot = math.radians(-14)
    xr = (x - cx) * math.cos(rot) - (y - cy) * math.sin(rot)
    yr = (x - cx) * math.sin(rot) + (y - cy) * math.cos(rot)
    radii = [64, 86, 110, 136, 182, 226, 266, 304]           # orbit radii (picture pixels, not to scale)
    sizes = [4.5, 7.0, 7.5, 5.8, 17.0, 14.0, 10.5, 10.0]
    colors = [col(0.62, 0.60, 0.57), col(0.95, 0.86, 0.62), col(0.25, 0.48, 0.90), col(0.85, 0.45, 0.25),
              col(0.85, 0.72, 0.56), col(0.92, 0.82, 0.58), col(0.62, 0.86, 0.90), col(0.28, 0.46, 0.92)]
    angles = [200, 320, 35, 250, 150, 290, 60, 220]
    glow = np.zeros((N, N, 3), np.float32)
    for rad in radii:
        e = np.sqrt(xr ** 2 + (yr / tilt) ** 2)
        line = np.exp(-((e - rad * SS) / (0.9 * SS)) ** 2)
        glow += line[..., None] * col(0.55, 0.65, 0.85) * 0.16
    # Sun
    ds = np.sqrt((x - cx) ** 2 + (y - cy) ** 2) / SS
    sun_body = smoothstep(31, 29, ds)
    img += sun_body[..., None] * lerp(col(1.0, 0.6, 0.15), col(1.0, 0.92, 0.6), np.clip(1 - ds / 30, 0, 1))
    alpha = np.maximum(alpha, sun_body)
    glow += (np.exp(-np.clip(ds - 29, 0, None) / 12) * 0.8 + np.exp(-ds / 60) * 0.25)[..., None] * col(1.0, 0.6, 0.2)
    # planets, lit from the Sun
    for k, (rad, size, pc, ang) in enumerate(zip(radii, sizes, colors, angles)):
        a = math.radians(ang)
        ex, ey = rad * math.cos(a), rad * math.sin(a) * tilt
        px = cx + (ex * math.cos(-rot) - ey * math.sin(-rot)) * SS
        py = cy + (ex * math.sin(-rot) + ey * math.cos(-rot)) * SS
        r = size * SS
        u, v = (x - px) / r, (py - y) / r
        d2 = u * u + v * v
        body = (d2 <= 1).astype(np.float32)
        z = np.sqrt(np.clip(1 - d2, 0, 1))
        lv = np.array([cx - px, py - cy, r * 2.0], np.float32)
        lv /= np.linalg.norm(lv)
        lam = np.clip(u * lv[0] + v * lv[1] + z * lv[2], 0, 1) ** 0.8 + 0.03
        shade = pc * lam[..., None]
        if k == 4:                                            # bands of Jupiter
            shade *= (0.85 + 0.15 * np.sin(v * 9))[..., None]
        img = img * (1 - body[..., None]) + shade * body[..., None]
        alpha = np.maximum(alpha, body)
        if k == 5:                                            # rings of Saturn
            ring_e = np.sqrt(((x - px) / (r * 2.2)) ** 2 + ((y - py) / (r * 0.55)) ** 2)
            ring = smoothstep(0.78, 0.82, ring_e) * smoothstep(1.0, 0.95, ring_e)
            ring *= ((y > py) | (d2 > 1))
            img = img * (1 - ring[..., None]) + col(0.85, 0.78, 0.62) * 0.9 * ring[..., None]
            alpha = np.maximum(alpha, ring)
    color = np.where(alpha[..., None] > 0, img, 0)
    return composite(bg, color, alpha, glow)


# ---------------------------------------------------------------------------------------------------------------------
def save_jpg(img, path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    arr = (np.clip(img, 0, 1) * 255 + 0.5).astype(np.uint8)
    # 96 dpi: the screensaver uses the DPI of the background for the font sizes (pixels = points * dpi / 72)
    Image.fromarray(arr).save(path, quality=95, subsampling=0, dpi=(96, 96))
    print("written:", path)


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(here, "..", "data_solarsystem")
    bg = make_background()
    save_jpg(bg, os.path.join(out, "default", "background.jpg"))
    # the background as the screensaver will read it (after JPEG compression), so the picture edges match exactly
    bgq = np.asarray(Image.open(os.path.join(out, "default", "background.jpg")).convert("RGB"), np.float32) / 255
    crop = bgq[PIC_Y:PIC_Y + PIC, PIC_X:PIC_X + PIC].copy()

    jobs = [
        ("default", lambda: render_overview(crop)),
        ("slide2", lambda: render_sun(crop)),
        ("slide3", lambda: (lambda m: planet(crop, m[0], 200, roll=math.radians(5), lon0=math.radians(10),
                                             bump=m[1], bump_strength=0.7))(tex_mercury())),
        ("slide4", lambda: planet(crop, tex_venus(), 250, roll=math.radians(8), limb=0.35,
                                  atmo=(col(1.0, 0.92, 0.70), 0.04, 0.55, 2.5))),
        ("slide5", lambda: render_earth(crop)),
        ("slide6", lambda: (lambda m: planet(crop, m[0], 230, bump=m[1], bump_strength=0.35))(tex_moon())),
        ("slide7", lambda: (lambda m: planet(crop, m[0], 230, roll=math.radians(-18), pitch=math.radians(4),
                                             lon0=math.radians(-55), bump=m[1], bump_strength=0.5,
                                             atmo=(col(1.0, 0.62, 0.45), 0.03, 0.35, 3.0)))(tex_mars())),
        ("slide8", lambda: planet(crop, tex_jupiter(), 285, roll=math.radians(-6), pitch=math.radians(4), limb=0.45)),
        ("slide9", lambda: render_saturn(crop)),
        ("slide10", lambda: planet(crop, tex_uranus(), 230, roll=math.radians(-82), pitch=math.radians(8), limb=0.5,
                                   atmo=(col(0.55, 0.85, 0.95), 0.03, 0.35, 3.0))),
        ("slide11", lambda: planet(crop, tex_neptune(), 235, roll=math.radians(-14), pitch=math.radians(6), limb=0.45,
                                   atmo=(col(0.35, 0.55, 1.0), 0.03, 0.45, 3.0))),
        ("slide12", lambda: (lambda m: planet(crop, m[0], 220, roll=math.radians(-6), pitch=math.radians(2),
                                              bump=m[1], bump_strength=0.5,
                                              atmo=(col(0.55, 0.70, 1.0), 0.02, 0.18, 4.0)))(tex_pluto())),
    ]
    for folder, job in jobs:
        save_jpg(job(), os.path.join(out, folder, "picture.jpg"))


if __name__ == "__main__":
    main()
