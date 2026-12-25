"""Run CA2's state-space experiments sequentially, without touching SpinRCP files."""
from pathlib import Path
import re
import shlex
import shutil
import subprocess
import sys
import tempfile

CODE = Path(__file__).resolve().parent
OUT = CODE.parent / "Report" / "state-space"
CONFIGS = dict(zip("ABCDEF", [(2,1), (3,1), (4,1), (2,2), (3,2), (2,3)]))
MODELS = {
    "baseline": "baseline",
    "service": "service_d_step",
    "idle": "clear_idle_id",
    "retry-service": "service_d_step",
    "retry-idle": "clear_idle_id",
}

def run(model, case, mode):
    n, m = CONFIGS[case]
    folder = CODE / MODELS[model]
    entry = "livelock.pml" if model.startswith("retry-") else "main.pml"
    args = [f"-DN={n}", f"-DM={m}", entry]
    flags = ["-DSAFETY"] if mode == "safety" else ["-DNP", "-DNOFAIR"]
    commands = [
        ["spin", "-a", *args],
        ["gcc", "-O2", "-DMEMLIM=2048", *flags, "-o", "pan", "pan.c"],
        ["./pan", "-m10000", "-w22", "-q" if mode == "safety" else "-l"],
    ]
    name = f"{model}-{case}-{mode}"
    print(name, flush=True)
    with tempfile.TemporaryDirectory() as work:
        for path in folder.glob("*.pml"):
            shutil.copy(path, work)
        log = f"Model: CA2/Code/{folder.name}/{entry}\n"
        for cmd in commands:
            proc = subprocess.run(cmd, cwd=work, stdout=subprocess.PIPE,
                                  stderr=subprocess.STDOUT, text=True)
            log += "$ " + shlex.join(cmd) + "\n" + proc.stdout
            if proc.returncode and "reached -DMEMLIM" not in log:
                raise RuntimeError(log[-2000:])
        (OUT / (name + ".txt")).write_text(log)
        if model.startswith("retry-"):
            if "non-progress cycle (at depth" not in log:
                raise RuntimeError("Expected the retry cycle")
            cmd = ["spin", "-t", "-r", "-s", *args]
            trace = subprocess.check_output(cmd, cwd=work, text=True)
            if "START OF CYCLE" not in trace:
                raise RuntimeError("Missing cycle in replay")
            (OUT / f"{model}-trace.txt").write_text(f"Model: CA2/Code/{folder.name}/{entry}\n$ " + shlex.join(cmd) + "\n" + trace)
        elif "errors: 0" not in log or "Search not completed" in log:
            print("Check incomplete run:", name, flush=True)


def metrics(path):
    log = path.read_text()
    def number(pattern, kind=int):
        value = re.search(pattern, log)
        if not value:
            raise ValueError(f"{path}: missing {pattern}")
        return kind(value[1])
    if "reached -DMEMLIM" in log or "out of memory" in log:
        status = "memory limit"
    elif "Search not completed" in log or "max search depth too small" in log:
        status = "incomplete"
    elif number(r"errors: (\d+)"):
        status = "error"
    else:
        status = "complete"
    return (status, number(r"State-vector (\d+)"), number(r"(\d+) states, stored"),
            number(r"(\d+) states, matched"), int(number(r"([0-9.e+]+) transitions", float)),
            number(r"depth reached (\d+)"), number(r"([\d.]+)\s+total actual memory", float),
            number(r"elapsed time ([\d.]+)", float))


def summarize():
    lines = ["# SPIN state-space results", "",
             "Each case links to its full commands and output. Memory includes the hash table. "
             "Times are SPIN's elapsed seconds, excluding compilation. A zero is below its timer resolution. "
             "Rows marked incomplete or memory-limited are partial counts.", ""]
    for mode in ("safety", "progress"):
        lines += [f"## {mode.title()} search", "",
                  "| Model | Case | N | M | Status | Bytes | Stored | Matched | Transitions | Depth | MB | Seconds |",
                  "|---|---|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|"]
        data = {}
        for model in ("baseline", "service", "idle"):
            for case, (n, m) in CONFIGS.items():
                path = OUT / f"{model}-{case}-{mode}.txt"
                if not path.exists():
                    continue
                row = data[model,case] = metrics(path)
                status, size, stored, matched, transitions, depth, mb, sec = row
                lines.append(f"| {model} | [{case}]({path.name}) | {n} | {m} | {status} | {size} | "
                             f"{stored:,} | {matched:,} | {transitions:,} | {depth} | {mb:.3f} | {sec:g} |")
        lines += ["", "### Change from baseline", "",
                  "Negative values mean a reduction. Percentages use completed runs for the same case only.", "",
                  "| Model | Case | Stored | Transitions | Memory (MB) | Time (s) |",
                  "|---|---|---:|---:|---:|---:|"]
        for (model, case), row in data.items():
            base = data.get(("baseline",case))
            if model == "baseline" or not base or base[0] != "complete" or row[0] != "complete":
                continue
            lines.append(f"| {model} | {case} | {row[2]/base[2]-1:+.2%} | {row[4]/base[4]-1:+.2%} | "
                         f"{row[6]-base[6]:+.3f} | {row[7]-base[7]:+.2f} |")
        lines.append("")
    (OUT / "results.md").write_text("\n".join(lines))


if __name__ == "__main__":
    OUT.mkdir(parents=True, exist_ok=True)
    for model in sys.argv[1:] or MODELS:
        if model not in MODELS:
            raise SystemExit("Choose from " + ", ".join(MODELS))
        cases = CONFIGS if model == "baseline" else ["E"]
        modes = ["safety", "progress"]
        if model.startswith("retry-"):
            cases, modes = ["A"], ["progress"]
        for case in cases:
            for mode in modes:
                run(model, case, mode)
    summarize()
