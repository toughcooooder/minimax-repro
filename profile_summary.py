"""GPU busy intervals within synchronized decode ranges from Nsight Systems."""

from pathlib import Path
import csv
import sqlite3


def merge(intervals):
    result = []
    for x, y in sorted(intervals):
        if result and x <= result[-1][1]:
            result[-1][1] = max(result[-1][1], y)
        else:
            result.append([x, y])
    return result


def duration(intervals):
    return sum(b - a for a, b in merge(intervals))


def profile(path):
    db = sqlite3.connect(f"file:{path}?mode=ro", uri=True)
    ranges = db.execute("""SELECT start,end,coalesce(text,s.value) from NVTX_EVENTS n
        LEFT JOIN StringIds s ON s.id=n.textId WHERE end IS NOT NULL ORDER BY start""").fetchall()
    rows = []
    for start, end, label in ranges:
        if not label or not label.startswith(("A2F2-", "A4F2-")):
            continue
        ks = db.execute(
            """SELECT start,end,deviceId,s.value from CUPTI_ACTIVITY_KIND_KERNEL k
            JOIN StringIds s ON k.demangledName=s.id WHERE start>=? and end<=?""",
            (start, end),
        ).fetchall()
        intervals = [[(x, y) for x, y, d, _ in ks if d == dev] for dev in [0, 1]]
        a, f = map(duration, intervals)
        assert a and f
        overlap = a + f - duration(intervals[0] + intervals[1])
        proj = [(x, y) for x, y, d, n in ks if d == 0 and "project<Projection<" in n]
        schedule, mode = label.split("-")
        expected = (
            0 if mode == "base" else 2 * int(schedule[1]) * (48 if path.stem == "moe" else 64)
        )
        assert len(proj) == expected, (path, label, len(proj), expected)
        rows.append(
            dict(
                kind=path.stem,
                schedule=schedule,
                mode=mode,
                range_ms=(end - start) / 1e6,
                gpu0_kernel_ms=a / 1e6,
                gpu1_kernel_ms=f / 1e6,
                overlap_ms=overlap / 1e6,
                gpu0_overlap_pct=round(overlap * 100 / a, 3),
                gpu1_overlap_pct=round(overlap * 100 / f, 3),
                projections=len(proj),
                projection_ms=duration(proj) / 1e6,
            )
        )
    db.close()
    assert len(rows) == 4, (path, ranges[:4])
    return rows


if __name__ == "__main__":
    rows = []
    for path in sorted(Path("measurements/profiles").glob("*.sqlite")):
        rows.extend(profile(path))
    with open("measurements/profile.csv", "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=rows[0].keys(), lineterminator="\n")
        w.writeheader()
        w.writerows(rows)
