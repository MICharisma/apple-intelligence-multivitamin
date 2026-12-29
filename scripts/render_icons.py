#!/usr/bin/env python3
"""Render the five original desk marks at Xcode's app-icon sizes with librsvg."""
import json
from pathlib import Path
import subprocess

APPS = Path(__file__).resolve().parents[1] / "Apps"
MARKS = {
    "Honorarium": ("ffac49", "c33919", """
        <g transform="rotate(-16 50 50)">
          <path d="M20 30h60v12a8 8 0 0 0 0 16v12H20V58a8 8 0 0 0 0-16Z"/>
          <path d="M61 35v4m0 9v4m0 9v4" stroke="#c33919" stroke-linecap="round" stroke-width="4"/>
          <path d="m43 37 4 9 9 4-9 4-4 9-4-9-9-4 9-4Z" fill="#d6541e"/>
        </g>"""),
    "Hashpurse": ("45a9ff", "25229e", """
        <path d="m50 24 28 47H22Z" fill="none" stroke="#fffbf0" stroke-width="6"/>
        <circle cx="50" cy="24" r="11"/><circle cx="22" cy="71" r="11"/><circle cx="78" cy="71" r="11"/>
        <path d="m50 36 0 15 18 12M50 51 32 63" stroke="#fffbf0" fill="none" stroke-width="4"/>
        <circle cx="50" cy="51" r="7" fill="#72e3fe"/>"""),
    "Chitbook": ("32cbaa", "015456", """
        <rect x="24" y="18" width="54" height="64" rx="8"/><rect x="34" y="18" width="4" height="64" fill="#088776"/>
        <path d="M45 37h21M55.5 27v20M45 64h21" stroke-width="5" stroke-linecap="round" stroke="#067266"/>
        <path d="M21 32h7M21 50h7M21 68h7" stroke-width="5" stroke-linecap="round" stroke="#c1fff3"/>"""),
    "Deedmark": ("ab86fe", "3b208f", """
        <path d="M36 48 20 82l13-3 6 9 15-36M64 48l16 34-13-3-6 9-15-36" fill="#e7ccff"/>
        <path d="m50 12 8 5 10 1 4 9 7 7-2 10 1 9-8 6-5 9H55l-5 4-9-5h-9l-4-8-8-6 2-10-2-10 8-6 4-9 10-1Z"/>
        <path d="m37 42 9 9 17-20" stroke="#6141b4" stroke-width="6" stroke-linecap="round" stroke-linejoin="round" fill="none"/>"""),
    "PaintedBench": ("ff7995", "a50c50", """
        <g transform="rotate(-16 50 50)">
          <rect x="22" y="25" width="56" height="50" rx="6"/>
          <circle cx="60" cy="40" r="8" fill="#ffb03f"/>
          <path d="m28 60 16-18 16 18 12-10v18H28Z" fill="#cd245d"/>
          <path d="m30 68 15-10 13 10" fill="#ff899c"/>
        </g>"""),
}


def render(name, top, bottom, mark):
    folder = APPS / name / "Assets.xcassets" / "AppIcon.appiconset"
    catalog = folder / "Contents.json"
    data = json.loads(catalog.read_text())
    for entry in data["images"]:
        size = int(entry["size"].split("x")[0]) * int(entry.get("scale", "1x")[0])
        ios = entry["idiom"] == "universal"
        entry["filename"] = "iOS.png" if ios else f"Mac-{entry['size']}-{entry['scale']}.png"
        transform = "" if ios else 'transform="translate(6 6) scale(.88)"'
        icon = f"""<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100">
          <defs><linearGradient id="wash" x1="0" y1="0" x2=".45" y2="1">
          <stop stop-color="#{top}"/><stop offset="1" stop-color="#{bottom}"/>
          </linearGradient></defs>
          <g {transform} fill="#fffbf0">
          <rect width="100" height="100" rx="{0 if ios else 22}" fill="url(#wash)"/>
          {mark}</g></svg>"""
        subprocess.run(["rsvg-convert", "-w", str(size), "-h", str(size),
                        "-o", folder / entry["filename"]], input=icon.encode(), check=True)
    catalog.write_text(json.dumps(data, indent=2) + "\n")


if __name__ == "__main__":
    for app, spec in MARKS.items():
        render(app, *spec)
