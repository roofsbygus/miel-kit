"""Pull saved-post links out of an Instagram data export.

Instagram: Settings > Accounts Center > Your information and permissions >
Download your information > pick "Saved", format JSON. Unzip it, then:

    ig2agent saved <unzipped folder or saved_posts.json> --out links.txt [--limit 30] [--skip N]

Newest saves come first. Works with any JSON in the export that holds
instagram.com/p/, /reel/ or /tv/ links, so small format changes don't break it.
"""
import json
import re
import sys
from pathlib import Path

LINK = re.compile(r"https?://(?:www\.)?instagram\.com/(?:[^/\s\"]+/)?(?:p|reel|reels|tv)/([A-Za-z0-9_-]+)")


def walk(node, found):
    """Collect (timestamp, shortcode) pairs from any nested JSON."""
    if isinstance(node, dict):
        ts = 0
        for v in node.values():
            if isinstance(v, (int, float)) and v > 1_000_000_000:
                ts = max(ts, int(v))
        for v in node.values():
            if isinstance(v, str):
                m = LINK.search(v)
                if m:
                    found.append((ts, m.group(1)))
            else:
                walk(v, found)
    elif isinstance(node, list):
        for v in node:
            walk(v, found)


def main(argv):
    if not argv or argv[0] in ("-h", "--help"):
        print(__doc__)
        return 0
    src = Path(argv[0]).expanduser()
    out, limit, skip = None, 0, 0
    i = 1
    while i < len(argv):
        if argv[i] == "--out":
            out = argv[i + 1]; i += 2
        elif argv[i] == "--limit":
            limit = int(argv[i + 1]); i += 2
        elif argv[i] == "--skip":
            skip = int(argv[i + 1]); i += 2
        else:
            sys.exit(f"unknown option: {argv[i]}")
    files = [src] if src.is_file() else sorted(src.rglob("*saved*.json"))
    if not files:
        sys.exit(f"no saved-posts JSON found in {src}")
    found = []
    for f in files:
        try:
            walk(json.loads(f.read_text(errors="replace")), found)
        except ValueError:
            continue
    seen, codes = set(), []
    for ts, code in sorted(found, key=lambda x: -x[0]):
        if code not in seen:
            seen.add(code)
            codes.append(code)
    total = len(codes)
    codes = codes[skip:]
    if limit:
        codes = codes[:limit]
    lines = [f"https://www.instagram.com/p/{c}/" for c in codes]
    text = "\n".join(lines) + "\n"
    if out:
        Path(out).expanduser().write_text(text)
        print(f"{len(lines)} links written to {out} ({total} saved posts in the export)")
    else:
        sys.stdout.write(text)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
