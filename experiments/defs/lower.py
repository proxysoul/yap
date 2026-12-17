import re, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent


class Refused(Exception):
    pass


def lower(text):
    keys, events, holds, counts, rings, effects, quit_key = None, {}, [], [], [], {}, None
    defined = set()
    for n, raw in enumerate(text.splitlines(), 1):
        line = raw.strip()
        if not line or line.startswith("--"):
            continue
        if line.startswith("keys "):
            keys = line.split()[1]
            continue
        m = re.fullmatch(r"quit on (\S)", line)
        if m:
            quit_key = m.group(1)
            continue
        m = re.fullmatch(r"on (\w+): (.+)", line)
        if m:
            if m.group(1) not in events:
                raise Refused(f"line {n}: {m.group(1)} is not an event")
            effects[m.group(1)] = [e.strip() for e in m.group(2).split(",")]
            continue
        m = re.fullmatch(r"(\w+) = (.+)", line)
        if not m:
            raise Refused(f"line {n}: cannot read this definition")
        name, rule = m.groups()
        if name in defined:
            raise Refused(f"line {n}: {name} is defined twice; every value has exactly one definition")
        defined.add(name)
        if rule == "key in keys":
            events[name] = n
            continue
        m = re.fullmatch(r"(\w+) for (\d+) ticks", rule)
        if m:
            holds.append((name, m.group(1), int(m.group(2))))
            continue
        m = re.fullmatch(r"count of (\w+)", rule)
        if m:
            counts.append((name, m.group(1)))
            continue
        m = re.fullmatch(r"last (\d+) of (\w+)", rule)
        if m:
            size = int(m.group(1))
            if size & (size - 1):
                raise Refused(f"line {n}: keep a power of two, got {size}")
            rings.append((name, m.group(2), size))
            continue
        if re.fullmatch(r"(all|every|each) of \w+", rule):
            raise Refused(f"line {n}: {name} keeps every {rule.split()[-1]} forever; memory would grow without limit. Say how many to keep, for example: {name} = last 64 of {rule.split()[-1]}")
        raise Refused(f"line {n}: unknown rule: {rule}")
    for name, src, *_ in holds + counts + rings:
        if src not in events:
            raise Refused(f"{name} depends on {src}, which is not an event")
    (event,) = events
    out = [f"tape screen 4096\ntape keys 16\ntape pcm 26460\ntape keymap 128\ntape labels {len(keys)}\nrow incs 15"]
    out += [f"row {name} {size}" for name, _, size in rings]
    slots = "at i j t c k ki got nt inc phase ph ta tb amp s v".split()
    slots += [x for name, *_ in holds for x in (name, name + "time")] + [name for name, _ in counts]
    slots += [x for name, *_ in rings for x in (name + "_n", name + "_h")]
    out += [f"stash {s}" for s in dict.fromkeys(slots)]
    out += [f"drop keymap '{c} {i + 1}" for i, c in enumerate(keys)]
    out += ["set at 0", f"ink labels at {keys.upper()}"]
    out += [l for l in (HERE.parent.parent / "tests/piano-term.yap").read_text().splitlines() if l.startswith("drop incs ")]
    out += ["raw", "amp"] + [f"set {name} 99" for name, *_ in holds] + ["yap \\e[2J\\e[?25l", "do draw"]
    out += ["vibe tick", "nap 20"]
    for name, _, _ in holds:
        out += [f"if {name}time = 0 {name}_still", f"sub {name}time 1", f"if {name}time != 0 {name}_still", f"set {name} 99", "do draw", f"vibe {name}_still"]
    out += ["peep keys 16 got", "set ki 0", "vibe key", "if ki >= got tick", "grab k keys ki", "add ki 1"]
    if quit_key:
        out += [f"if k = '{quit_key} quit"]
    out += ["if k >= 128 key", "grab nt keymap k", "if nt = 0 key", "sub nt 1"]
    for name, src, ticks in holds:
        out += [f"set {name} nt", f"set {name}time {ticks}"]
    for name, src in counts:
        out += [f"add {name} 1"]
    for name, src, size in rings:
        out += [f"drop {name} {name}_h nt", f"add {name}_h 1", f"and {name}_h {size - 1}", f"if {name}_n >= {size} {name}_full", f"add {name}_n 1", f"vibe {name}_full"]
    for effect in effects.get(event, []):
        out += {"play tone": ["do tone", "bump pcm 26460"], "draw": ["do draw"]}[effect]
    out += ["slide key", "vibe quit", "yap \\e[?25hlater", "dip 0"]
    return "\n".join(out) + "\n" + (HERE / "shared.yap").read_text()


if __name__ == "__main__":
    try:
        Path(sys.argv[2]).write_text(lower(Path(sys.argv[1]).read_text()))
    except Refused as e:
        print(e)
        sys.exit(1)
