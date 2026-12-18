#!/usr/bin/env python3
"""README uchun banner yasaydi: docs/images/banner.svg

Ishlatish:  python3 scripts/make-banner.py
Faqat Python standart kutubxonasi kerak. SVG'ni PNG'ga aylantirish ixtiyoriy
(README docs/images/banner.png ni ko'rsatadi, u shu SVG'dan brauzerda olingan).
"""
from pathlib import Path

W, H = 1280, 400
BG, GRID = "#0b1020", "#16203a"
INK, MUTED = "#e8eefc", "#8ea3d6"
BLUE, TEAL, AMBER, VIOLET, GREEN = "#4f7cf5", "#2bb3a3", "#f2b134", "#9b7af5", "#38c172"
FONT = "ui-monospace, 'SFMono-Regular', Menlo, Consolas, 'DejaVu Sans Mono', monospace"

out = []
add = out.append
add(f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">')
add(f'<rect width="{W}" height="{H}" rx="18" fill="{BG}"/>')

# Fon: nuqtali to'r
for x in range(20, W, 40):
    for y in range(20, H, 40):
        add(f'<circle cx="{x}" cy="{y}" r="1.3" fill="{GRID}"/>')

# Logo: kub (5 ta yuz, favicon.svg dagi shakl asosida)
def cube(cx, cy, s, fill, stroke):
    pts = [
        [(0, -13), (12, -6), (0, 1), (-12, -6)],
        [(-12, -6), (0, 1), (0, 7), (-12, 0)],
        [(12, -6), (0, 1), (0, 7), (12, 0)],
        [(-12, 0.6), (0, 7.6), (0, 13.5), (-12, 6.5)],
        [(12, 0.6), (0, 7.6), (0, 13.5), (12, 6.5)],
    ]
    for face in pts:
        d = " ".join(f"{cx + px * s:.1f},{cy + py * s:.1f}" for px, py in face)
        add(f'<polygon points="{d}" fill="{fill}" stroke="{stroke}" stroke-width="{1.2 * s:.1f}" stroke-linejoin="round"/>')

cube(92, 96, 3.0, "#7aa0f5", BG)

add(f'<text x="160" y="92" font-family="{FONT}" font-size="46" font-weight="700" fill="{INK}" letter-spacing="3">PROTOCOL <tspan font-style="italic" fill="#7aa0f5">EXPLORER</tspan></text>')
add(f'<text x="162" y="128" font-family="{FONT}" font-size="19" fill="{MUTED}" letter-spacing="2">INTERNET QANDAY ISHLASHINI PAKETMA-PAKET O\u02bbRGANING</text>')

# Teglar
tags = ["39 protokol", "22 til", "o\u02bbzbekcha", "baytma-bayt tahlil", "Docker + Nginx"]
x = 162
for t in tags:
    w = 16 + len(t) * 10.4
    add(f'<rect x="{x}" y="152" width="{w:.0f}" height="30" rx="6" fill="none" stroke="#2b3a66"/>')
    add(f'<text x="{x + w / 2:.0f}" y="172" font-family="{FONT}" font-size="15" fill="{INK}" text-anchor="middle">{t}</text>')
    x += w + 12

# Tarmoq sxemasi: Mijoz -> Router -> Internet -> Server
nodes = [("Mijoz", 150, 300), ("Router", 430, 300), ("Internet", 710, 300), ("Server", 990, 300)]
for (_, x1, y1), (_, x2, y2) in zip(nodes, nodes[1:]):
    add(f'<line x1="{x1 + 46}" y1="{y1}" x2="{x2 - 46}" y2="{y2}" stroke="#3a4b80" stroke-width="2" stroke-dasharray="6 7"/>')
for name, x, y in nodes:
    add(f'<rect x="{x - 46}" y="{y - 30}" width="92" height="60" rx="10" fill="#111a33" stroke="{BLUE}" stroke-width="2"/>')
    add(f'<text x="{x}" y="{y + 6}" font-family="{FONT}" font-size="16" fill="{INK}" text-anchor="middle">{name}</text>')

# Yo'ldagi paketlar (ranglar dasturdagi legendaga o'xshash: DNS, TCP, so'rov, javob)
packets = [(250, BLUE, "DNS"), (330, TEAL, "TCP"), (560, AMBER, "GET"), (845, VIOLET, "200"), (905, GREEN, "TLS")]
for px, col, label in packets:
    add(f'<rect x="{px - 22}" y="{300 - 44}" width="44" height="22" rx="5" fill="{col}"/>')
    add(f'<text x="{px}" y="{300 - 28}" font-family="{FONT}" font-size="12" font-weight="700" fill="{BG}" text-anchor="middle">{label}</text>')

# OSI qatlamlari ustuni
osi = ["7 Ilova", "6 Taqdimot", "5 Sessiya", "4 Transport", "3 Tarmoq", "2 Kanal", "1 Jismoniy"]
add(f'<text x="1110" y="60" font-family="{FONT}" font-size="14" fill="{MUTED}" letter-spacing="2">OSI</text>')
for i, name in enumerate(osi):
    y = 74 + i * 40
    active = name.startswith(("7", "4", "3"))
    add(f'<rect x="1110" y="{y}" width="140" height="32" rx="6" fill="{BLUE if active else "#111a33"}" stroke="#2b3a66"/>')
    add(f'<text x="1122" y="{y + 21}" font-family="{FONT}" font-size="14" fill="{INK}">{name}</text>')

# Pastki qator: hex baytlar
hexline = "45 00 00 3c 1c 46 40 00 40 06 b1 e6 c0 a8 01 0a cb 00 71 0a"
add(f'<text x="104" y="372" font-family="{FONT}" font-size="15" fill="#3f5291" letter-spacing="1.5">0000  {hexline}</text>')

add("</svg>")

target = Path(__file__).resolve().parent.parent / "docs" / "images" / "banner.svg"
target.parent.mkdir(parents=True, exist_ok=True)
target.write_text("\n".join(out) + "\n", encoding="utf-8")
print(f"Yozildi: {target}")
