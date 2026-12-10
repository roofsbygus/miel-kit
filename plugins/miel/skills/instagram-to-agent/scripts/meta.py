"""Write meta.md for one fetched post, or INDEX.md for a whole folder (--index).

meta.md holds what the agent needs to read a post cheaply: creator, date, link,
length, the caption, and the transcript as [mm:ss] lines for citing.
"""
import json
import re
import subprocess
import sys
from datetime import datetime
from pathlib import Path


def srt_lines(path: Path):
    out = []
    if not path.exists():
        return out
    for block in path.read_text(errors="replace").strip().split("\n\n"):
        rows = block.splitlines()
        if len(rows) < 3:
            continue
        m = re.match(r"(\d+):(\d+):(\d+)", rows[1])
        if not m:
            continue
        h, mi, s = (int(x) for x in m.groups())
        total = h * 3600 + mi * 60 + s
        stamp = f"{total // 60}:{total % 60:02d}"
        out.append(f"[{stamp}] " + " ".join(r.strip() for r in rows[2:]))
    return out


def load_info(d: Path):
    p = d / "audio.info.json"
    if not p.exists():
        return {}
    try:
        return json.loads(p.read_text(errors="replace"))
    except ValueError:
        return {}


def summary(d: Path):
    info = load_info(d)
    owner = info.get("channel") or info.get("uploader_id") or info.get("uploader") or "unknown"
    ts = info.get("timestamp")
    date = datetime.fromtimestamp(ts).strftime("%Y-%m-%d") if ts else (info.get("upload_date") or "")
    if len(date) == 8 and date.isdigit():
        date = f"{date[:4]}-{date[4:6]}-{date[6:]}"
    caption = (info.get("description") or "").strip()
    lines = srt_lines(d / "transcript.srt")
    words = sum(len(l.split()) - 1 for l in lines)
    dur = info.get("duration")
    if not dur and (d / "audio.m4a").exists():
        try:
            r = subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration",
                                "-of", "csv=p=0", str(d / "audio.m4a")],
                               capture_output=True, text=True, timeout=30)
            dur = float(r.stdout.strip() or 0) or None
        except (OSError, ValueError, subprocess.TimeoutExpired):
            dur = None
    return {
        "code": d.name,
        "owner": owner,
        "date": date,
        "url": info.get("webpage_url") or f"https://www.instagram.com/reel/{d.name}/",
        "duration": f"{int(dur) // 60}:{int(dur) % 60:02d}" if dur else "",
        "likes": info.get("like_count"),
        "comments": info.get("comment_count"),
        "caption": caption,
        "lines": lines,
        "words": words,
        "no_audio": (d / "NO_AUDIO").exists(),
        "has_video": (d / "video.mp4").exists(),
    }


def write_meta(d: Path):
    s = summary(d)
    parts = [
        f"# {s['owner']} · {s['code']}",
        "",
        f"- Link: {s['url']}",
        f"- Posted: {s['date'] or 'unknown'} · Length: {s['duration'] or 'n/a'} · "
        f"Likes: {s['likes'] if s['likes'] is not None else 'n/a'} · Comments: {s['comments'] if s['comments'] is not None else 'n/a'}",
        f"- Video file: {'video.mp4' if s['has_video'] else 'not downloaded (fetch with --video to cut clips)'}",
        "",
        "## Caption",
        "",
        s["caption"] or "(no caption)",
        "",
        "## Transcript",
        "",
    ]
    if s["no_audio"]:
        parts.append("(image or carousel post: no audio)")
    elif s["lines"]:
        parts.extend(s["lines"])
    else:
        parts.append("(no transcript: see fetch.log)")
    (d / "meta.md").write_text("\n".join(parts) + "\n")


def write_index(root: Path):
    rows = []
    for d in sorted(p for p in root.iterdir() if p.is_dir()):
        if not (d / "audio.info.json").exists():
            continue
        if not (d / "meta.md").exists():
            write_meta(d)
        s = summary(d)
        first = s["caption"].splitlines()[0][:90] if s["caption"] else ""
        first = first.replace("|", "/")
        kind = "image" if s["no_audio"] else f"{s['words']} words"
        rows.append(f"| {s['code']} | {s['owner']} | {s['date']} | {s['duration']} | {kind} | {first} |")
    out = [
        f"# Instagram index: {root.name}",
        "",
        f"{len(rows)} posts. Read each post's meta.md for its caption and transcript.",
        "",
        "| Code | Creator | Posted | Length | Content | Caption starts |",
        "|---|---|---|---|---|---|",
        *rows,
    ]
    (root / "INDEX.md").write_text("\n".join(out) + "\n")
    print(f"Wrote {root / 'INDEX.md'} ({len(rows)} posts)")


if __name__ == "__main__":
    if len(sys.argv) == 3 and sys.argv[1] == "--index":
        write_index(Path(sys.argv[2]).expanduser())
    elif len(sys.argv) == 2:
        write_meta(Path(sys.argv[1]).expanduser())
    else:
        sys.exit("usage: meta.py DIR | meta.py --index ROOT")
