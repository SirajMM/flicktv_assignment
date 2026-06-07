"""Generate app launcher icons that mirror the AnimatedWallet logo on MoneyPage.

Renders a master 1024x1024 PNG, then writes platform-specific sizes for
Android (mipmap-*/ic_launcher.png) and iOS (Assets.xcassets/AppIcon.appiconset).
"""

from __future__ import annotations

import os
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parents[1]

BG = (14, 13, 17, 255)           # AppColors.bg  #0E0D11
GOLD_A = (224, 180, 0, 255)      # AppColors.goldA #E0B400
GOLD_B = (156, 126, 0, 255)      # AppColors.goldB #9C7E00
FLAP_A = (62, 107, 18, 255)      # AppColors.flapA #3E6B12
FLAP_B = (34, 61, 0, 255)        # AppColors.flapB #223D00


def lerp(a: tuple[int, int, int, int], b: tuple[int, int, int, int], t: float):
    return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(4))


def linear_gradient(size: tuple[int, int], start, end, direction: str) -> Image.Image:
    """direction in {'tl-br','tr-bl'} matches Flutter's diagonal gradients."""
    w, h = size
    img = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    px = img.load()
    for y in range(h):
        for x in range(w):
            if direction == "tl-br":
                t = (x + y) / max(1, (w + h - 2))
            else:  # tr-bl
                t = ((w - 1 - x) + y) / max(1, (w + h - 2))
            px[x, y] = lerp(start, end, t)
    return img


def rounded_mask(size: tuple[int, int], radius: int) -> Image.Image:
    mask = Image.new("L", size, 0)
    d = ImageDraw.Draw(mask)
    d.rounded_rectangle((0, 0, size[0] - 1, size[1] - 1), radius=radius, fill=255)
    return mask


def rounded_gradient(size, start, end, direction, radius) -> Image.Image:
    grad = linear_gradient(size, start, end, direction)
    grad.putalpha(rounded_mask(size, radius))
    return grad


def find_rupee_font(size: int) -> ImageFont.FreeTypeFont:
    candidates = [
        "C:/Windows/Fonts/seguibl.ttf",   # Segoe UI Black (best ₹ rendering)
        "C:/Windows/Fonts/segoeuib.ttf",  # Segoe UI Bold
        "C:/Windows/Fonts/arialbd.ttf",   # Arial Bold
        "C:/Windows/Fonts/segoeui.ttf",
        "C:/Windows/Fonts/arial.ttf",
    ]
    for path in candidates:
        if os.path.exists(path):
            return ImageFont.truetype(path, size)
    return ImageFont.load_default()


def render_master(canvas: int = 1024) -> Image.Image:
    """Render the wallet logo on a square dark background at canvas x canvas."""
    img = Image.new("RGBA", (canvas, canvas), BG)

    # Layout: the wallet logo occupies the inner padded square.
    pad = int(canvas * 0.16)
    inner = canvas - 2 * pad

    # Mirror AnimatedWallet proportions: width = size, height = size * 0.82,
    # full stack height = h * 1.22 = size * 1.0004 ~ size.
    wallet_w = inner
    wallet_h = int(wallet_w * 0.82)
    stack_h = int(wallet_h * 1.22)

    # Center the stack vertically inside the inner square.
    x0 = pad
    y0 = pad + (inner - stack_h) // 2

    # ---- Flap (drawn first, behind the body) ----
    flap_w = int(wallet_w * 0.82)
    flap_h = int(wallet_h * 0.55)
    flap_radius = int(wallet_w * 0.085)
    flap = rounded_gradient(
        (flap_w, flap_h), FLAP_A, FLAP_B, "tl-br", flap_radius
    )
    flap_x = x0 + (wallet_w - flap_w) // 2
    flap_y = y0
    img.alpha_composite(flap, (flap_x, flap_y))

    # ---- Body shadow ----
    body_w = wallet_w
    body_h = wallet_h
    body_radius = int(wallet_w * 0.11)
    shadow = Image.new("RGBA", (canvas, canvas), (0, 0, 0, 0))
    sd = ImageDraw.Draw(shadow)
    body_x = x0
    body_y = y0 + stack_h - body_h
    sd.rounded_rectangle(
        (body_x, body_y + int(body_h * 0.08),
         body_x + body_w, body_y + body_h + int(body_h * 0.10)),
        radius=body_radius,
        fill=(0, 0, 0, 160),
    )
    shadow = shadow.filter(ImageFilter.GaussianBlur(radius=canvas * 0.022))
    img.alpha_composite(shadow)

    # ---- Body (gradient) ----
    body = rounded_gradient(
        (body_w, body_h), GOLD_A, GOLD_B, "tr-bl", body_radius
    )
    img.alpha_composite(body, (body_x, body_y))

    # ---- ₹ symbol on the body ----
    # Match Flutter: fontSize = h * 0.46  (h is wallet_h)
    font_size = int(body_h * 0.62)  # slightly larger for icon legibility
    font = find_rupee_font(font_size)
    glyph = "₹"  # ₹

    # Draw the glyph to its own layer so we can center via the actual bbox.
    glyph_layer = Image.new("RGBA", (body_w, body_h), (0, 0, 0, 0))
    gd = ImageDraw.Draw(glyph_layer)
    bbox = gd.textbbox((0, 0), glyph, font=font)
    gw = bbox[2] - bbox[0]
    gh = bbox[3] - bbox[1]
    gx = (body_w - gw) // 2 - bbox[0]
    gy = (body_h - gh) // 2 - bbox[1]
    gd.text((gx, gy), glyph, font=font, fill=(255, 255, 255, 255))
    img.alpha_composite(glyph_layer, (body_x, body_y))

    return img


ANDROID_SIZES = {
    "mipmap-mdpi": 48,
    "mipmap-hdpi": 72,
    "mipmap-xhdpi": 96,
    "mipmap-xxhdpi": 144,
    "mipmap-xxxhdpi": 192,
}

IOS_SIZES = {
    "Icon-App-20x20@1x.png": 20,
    "Icon-App-20x20@2x.png": 40,
    "Icon-App-20x20@3x.png": 60,
    "Icon-App-29x29@1x.png": 29,
    "Icon-App-29x29@2x.png": 58,
    "Icon-App-29x29@3x.png": 87,
    "Icon-App-40x40@1x.png": 40,
    "Icon-App-40x40@2x.png": 80,
    "Icon-App-40x40@3x.png": 120,
    "Icon-App-60x60@2x.png": 120,
    "Icon-App-60x60@3x.png": 180,
    "Icon-App-76x76@1x.png": 76,
    "Icon-App-76x76@2x.png": 152,
    "Icon-App-83.5x83.5@2x.png": 167,
    "Icon-App-1024x1024@1x.png": 1024,
}


def main() -> None:
    master = render_master(1024)

    # Save the master to tool/ for inspection.
    (ROOT / "tool").mkdir(exist_ok=True)
    master.save(ROOT / "tool" / "app_icon_master.png")

    # Android legacy launcher icons (square PNGs).
    android_res = ROOT / "android" / "app" / "src" / "main" / "res"
    for folder, size in ANDROID_SIZES.items():
        out_dir = android_res / folder
        out_dir.mkdir(parents=True, exist_ok=True)
        resized = master.resize((size, size), Image.LANCZOS)
        resized.save(out_dir / "ic_launcher.png")

    # iOS AppIcon set.
    ios_dir = ROOT / "ios" / "Runner" / "Assets.xcassets" / "AppIcon.appiconset"
    for filename, size in IOS_SIZES.items():
        resized = master.resize((size, size), Image.LANCZOS)
        # iOS icons should be opaque (no alpha).
        rgb = Image.new("RGB", resized.size, BG[:3])
        rgb.paste(resized, mask=resized.split()[3])
        rgb.save(ios_dir / filename)

    print("App icons written.")


if __name__ == "__main__":
    main()