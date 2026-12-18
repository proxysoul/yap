import json
import random
import shutil
import sys
from pathlib import Path

MASK = 0xFFFFFFFF
ROWS = 16
TICKS = 40
TABLES_PER_FILE = 10
KINDS = [
    ("mill", ["heat", "stock", "wear", "crew"]),
    ("mine", ["ore", "drills", "wear", "crew"]),
    ("farm", ["grain", "water", "pests", "crew"]),
    ("ship", ["fuel", "cargo", "rust", "crew"]),
    ("oven", ["heat", "bread", "ash", "size"]),
    ("hive", ["honey", "bees", "mood", "size"]),
    ("forge", ["heat", "iron", "wear", "crew"]),
    ("dock", ["cargo", "boats", "rust", "crew"]),
    ("well", ["water", "depth", "silt", "size"]),
    ("barn", ["hay", "cows", "mood", "size"]),
    ("lab", ["power", "heat", "notes", "staff"]),
    ("shop", ["stock", "cash", "mood", "staff"]),
    ("mint", ["gold", "coins", "wear", "staff"]),
    ("inn", ["food", "beds", "mood", "staff"]),
    ("pump", ["water", "power", "rust", "size"]),
    ("kiln", ["heat", "pots", "ash", "size"]),
]
GROUPS = [
    ("market", ["ore", "grain", "price", "cash"]),
    ("bank", ["cash", "debt", "rate"]),
    ("city", ["food", "mood", "jobs"]),
    ("grid", ["power", "load", "price"]),
]
TEMPLATES = ["cool", "grow", "ship", "buy", "wear", "rest", "mix"]


def num(n):
    return ("num", n)


def col(c):
    return ("col", c)


def sh(g, v):
    return ("sh", g, v)


def bin_(op, a, b):
    return ("bin", op, a, b)


def generate(n_rules, seed=7):
    rng = random.Random(seed)
    per_file = TABLES_PER_FILE * 9 + len(GROUPS)
    files = max(1, round(n_rules / per_file))
    count = {}
    tables, groups, rules, helpers = [], [], [], []
    used_helpers = set()
    for f in range(files):
        fgroups = []
        for kind, vars_ in GROUPS:
            count[kind] = count.get(kind, 0) + 1
            name = kind if count[kind] == 1 else f"{kind}{count[kind]}"
            groups.append({"name": name, "vars": list(vars_), "file": f})
            fgroups.append(groups[-1])
        for g in fgroups:
            a, b = g["vars"][0], g["vars"][-1]
            rules.append({"name": f"bal{g['name']}", "event": "tick", "table": None, "cond": None, "writes": [f"{g['name']}.{a}", f"{g['name']}.{b}"], "file": f,
                          "body": [("if", ("cmp", ">", sh(g["name"], a), sh(g["name"], b)), [("add", sh(g["name"], a), num(MASK)), ("add", sh(g["name"], b), num(1))], [])]})
        for t in range(TABLES_PER_FILE):
            kind, cols = KINDS[(f * TABLES_PER_FILE + t) % len(KINDS)]
            count[kind] = count.get(kind, 0) + 1
            tname = kind if count[kind] == 1 else f"{kind}{count[kind]}"
            tables.append({"name": tname, "cols": list(cols), "file": f})
            g = fgroups[rng.randrange(len(fgroups))]
            gv = g["vars"][rng.randrange(len(g["vars"]))]
            free = cols[:3]
            body = []
            for c in cols:
                body.append(("set", col(c), bin_("+", bin_("%", bin_("*", ("id",), num(rng.randint(3, 13))), num(rng.randint(30, 90))), num(rng.randint(1, 9)))))
            rules.append({"name": f"setup{tname}", "event": "start", "table": tname, "cond": None, "writes": list(cols), "body": body, "file": f})
            for tpl in TEMPLATES:
                a, b = rng.sample(free, 2)
                name = f"{tpl}{tname}"
                if tpl == "cool":
                    lim = rng.randint(30, 70)
                    d = rng.randint(1, 5)
                    r = {"cond": ("cmp", ">", col(a), num(lim)), "writes": [a], "body": [("sub", col(a), num(d))]}
                elif tpl == "grow":
                    cap = rng.randint(80, 200)
                    r = {"cond": ("cmp", "<", col(a), num(cap)), "writes": [a], "body": [("add", col(a), bin_("+", bin_("%", col(b), num(rng.randint(3, 9))), num(1)))]}
                elif tpl == "ship":
                    lim = rng.randint(20, 60)
                    d = rng.randint(2, 9)
                    r = {"cond": ("cmp", ">", col(a), num(lim)), "writes": [a, f"{g['name']}.{gv}"], "body": [("sub", col(a), num(d)), ("add", sh(g["name"], gv), num(d))]}
                elif tpl == "buy":
                    lim = rng.randint(10, 60)
                    d = rng.randint(1, 4)
                    r = {"cond": ("cmp", ">", sh(g["name"], gv), num(lim)), "writes": [f"{g['name']}.{gv}", a], "body": [("sub", sh(g["name"], gv), num(d)), ("add", col(a), num(d))]}
                elif tpl == "wear":
                    h = len(tables) // 4
                    while len(helpers) <= h:
                        k = len(helpers)
                        helpers.append({"name": f"rate{k}", "div": 2 + k % 19, "add": 2 + (k // 19) % 19})
                    hp = helpers[h]
                    used_helpers.add(h)
                    cap = rng.randint(100, 250)
                    r = {"cond": ("cmp", "<", col(a), num(cap)), "writes": [a], "body": [("add", col(a), ("call", hp["name"], col(b)))]}
                elif tpl == "rest":
                    k = rng.randint(3, 7)
                    r = {"cond": None, "writes": [a, b], "body": [("if", ("cmp", "==", bin_("%", ("now",), num(k)), num(0)), [("set", col(a), bin_("/", col(a), num(2)))], [("add", col(b), num(1))])]}
                else:
                    r = {"cond": ("cmp", ">", col(a), col(b)), "writes": [b], "body": [("add", col(b), bin_("/", bin_("-", col(a), col(b)), num(4)))]}
                rules.append({"name": name, "event": "tick", "table": tname, "file": f, **r})
            s = bin_("*", sh("audit", "sum"), num(31))
            for c, m in zip(cols, (1, 3, 7, 11)):
                s = bin_("+", s, col(c) if m == 1 else bin_("*", col(c), num(m)))
            rules.append({"name": f"sum{tname}", "event": "end", "table": tname, "cond": None, "writes": ["audit.sum"], "body": [("set", sh("audit", "sum"), s)], "file": f})
    report = []
    for g in groups:
        for v in g["vars"]:
            report.append(("print", f"{g['name']}.{v}", sh(g["name"], v)))
    report.append(("print", "audit.sum", sh("audit", "sum")))
    rules.append({"name": "report", "event": "end", "table": None, "cond": None, "writes": [], "body": report, "file": "report"})
    return {"ticks": TICKS, "rows": ROWS, "files": files, "tables": tables, "groups": groups + [{"name": "audit", "vars": ["sum"], "file": "world"}], "helpers": helpers, "rules": rules}


def helper_map(spec):
    return {h["name"]: h for h in spec["helpers"]}


def model(spec):
    helpers = helper_map(spec)
    cols = {t["name"]: {c: [0] * spec["rows"] for c in t["cols"]} for t in spec["tables"]}
    shared = {f"{g['name']}.{v}": 0 for g in spec["groups"] for v in g["vars"]}
    out = []
    state = {"now": 0}

    def ev(e, row, tc):
        k = e[0]
        if k == "num":
            return e[1] & MASK
        if k == "col":
            return tc[e[1]][row]
        if k == "sh":
            return shared[f"{e[1]}.{e[2]}"]
        if k == "id":
            return row
        if k == "now":
            return state["now"]
        if k == "call":
            h = helpers[e[1]]
            return (ev(e[2], row, tc) // h["div"] + h["add"]) & MASK
        a, b = ev(e[2], row, tc), ev(e[3], row, tc)
        op = e[1]
        if op == "+":
            return (a + b) & MASK
        if op == "-":
            return (a - b) & MASK
        if op == "*":
            return (a * b) & MASK
        if op == "/":
            return a // b
        return a % b

    def cond(c, row, tc):
        if c[0] == "and":
            return cond(c[1], row, tc) and cond(c[2], row, tc)
        a, b = ev(c[2], row, tc), ev(c[3], row, tc)
        return {">": a > b, "<": a < b, "==": a == b, "!=": a != b, ">=": a >= b, "<=": a <= b}[c[1]]

    def put(target, value, row, tc):
        if target[0] == "col":
            tc[target[1]][row] = value & MASK
        else:
            shared[f"{target[1]}.{target[2]}"] = value & MASK

    def run(stmts, row, tc):
        for s in stmts:
            k = s[0]
            if k == "set":
                put(s[1], ev(s[2], row, tc), row, tc)
            elif k == "add":
                put(s[1], ev(s[1], row, tc) + ev(s[2], row, tc), row, tc)
            elif k == "sub":
                put(s[1], ev(s[1], row, tc) - ev(s[2], row, tc), row, tc)
            elif k == "if":
                run(s[2] if cond(s[1], row, tc) else s[3], row, tc)
            elif k == "print":
                out.append(f"{s[1]} {ev(s[2], row, tc)}")

    def fire(r):
        if r["table"] is None:
            if r["cond"] is None or cond(r["cond"], 0, None):
                run(r["body"], 0, None)
            return
        tc = cols[r["table"]]
        for row in range(spec["rows"]):
            if r["cond"] is None or cond(r["cond"], row, tc):
                run(r["body"], row, tc)

    phases = {e: [r for r in spec["rules"] if r["event"] == e] for e in ("start", "tick", "end")}
    for r in phases["start"]:
        fire(r)
    for t in range(spec["ticks"]):
        state["now"] = t
        for r in phases["tick"]:
            fire(r)
    for r in phases["end"]:
        fire(r)
    return out


PREC = {"+": 1, "-": 1, "*": 2, "/": 2, "%": 2}


def expr(e, ref, helpers, call_inline=True):
    k = e[0]
    if k == "num":
        return "0xFFFFFFFF" if e[1] == MASK else str(e[1])
    if k in ("col", "sh", "id", "now"):
        return ref(e)
    if k == "call":
        h = helpers[e[1]]
        if call_inline:
            return expr(("bin", "+", ("bin", "/", e[2], ("num", h["div"])), ("num", h["add"])), ref, helpers)
        return f"{e[1]}({expr(e[2], ref, helpers, False)})"
    op = e[1]

    def side(x, right):
        s = expr(x, ref, helpers, call_inline)
        if x[0] == "bin" and (PREC[x[1]] < PREC[op] or (right and PREC[x[1]] == PREC[op])):
            return f"({s})"
        if x[0] == "call" and call_inline and PREC[op] >= 1:
            return f"({s})"
        return s
    return f"{side(e[2], False)} {op} {side(e[3], True)}"


def cond_text(c, ref, helpers, inline=True, conj="&&"):
    if c[0] == "and":
        return f"{cond_text(c[1], ref, helpers, inline, conj)} {conj} {cond_text(c[2], ref, helpers, inline, conj)}"
    return f"{expr(c[2], ref, helpers, inline)} {c[1]} {expr(c[3], ref, helpers, inline)}"


def yap_ref(e):
    if e[0] == "col":
        return e[1]
    if e[0] == "sh":
        return f"{e[1]}.{e[2]}"
    return e[0]


def yap_stmts(stmts, helpers, indent, inline=True):
    pad = "  " * indent
    lines = []
    for s in stmts:
        k = s[0]
        if k in ("set", "add", "sub"):
            op = {"set": "=", "add": "+=", "sub": "-="}[k]
            value = s[2]
            if k == "add" and value == ("num", MASK):
                op, value = "-=", ("num", 1)
            lines.append(f"{pad}{yap_ref(s[1])} {op} {expr(value, yap_ref, helpers, inline)}")
        elif k == "if":
            lines.append(f"{pad}if {cond_text(s[1], yap_ref, helpers, inline)} {{")
            lines += yap_stmts(s[2], helpers, indent + 1, inline)
            if s[3]:
                lines.append(f"{pad}}} else {{")
                lines += yap_stmts(s[3], helpers, indent + 1, inline)
            lines.append(f"{pad}}}")
        elif k == "print":
            lines.append(f'{pad}print "{s[1]}", {expr(s[2], yap_ref, helpers, inline)}')
    return lines


def file_name(f):
    return f if isinstance(f, str) else f"group{f:02d}"


def emit_yap(spec, out, formulas=False):
    out = Path(out)
    if out.exists():
        shutil.rmtree(out)
    out.mkdir(parents=True)
    helpers = helper_map(spec)
    texts = {}
    for f in list(range(spec["files"])) + ["report"]:
        texts[f] = []
    for g in spec["groups"]:
        if g["file"] != "world":
            texts[g["file"]].append(f"shared {g['name']} {' '.join(g['vars'])}")
    tables = {t["name"]: t for t in spec["tables"]}
    seen = set()
    for r in spec["rules"]:
        lines = texts[r["file"]]
        if r["table"] and r["table"] not in seen:
            seen.add(r["table"])
            t = tables[r["table"]]
            lines.append("")
            lines.append(f"table {t['name']} {spec['rows']} {' '.join(t['cols'])}")
        head = f"rule {r['name']} {r['event']}"
        if r["table"]:
            head += f" {r['table']}"
            if r["cond"]:
                head += f": {cond_text(r['cond'], yap_ref, helpers)}"
        elif r["cond"]:
            head += f": {cond_text(r['cond'], yap_ref, helpers)}"
        if r["writes"]:
            head += " writes " + " ".join(r["writes"])
        lines.append("")
        lines.append(head)
        lines += yap_stmts(r["body"], helpers, 1, not formulas)
    world = [f"ticks {spec['ticks']}"] + [f"shared {g['name']} {' '.join(g['vars'])}" for g in spec["groups"] if g["file"] == "world"]
    if formulas:
        world.append("use formulas.yap")
        (out / "formulas.yap").write_text("".join(f"formula {h['name']} x = x / {h['div']} + {h['add']}\n" for h in spec["helpers"]))
    world += [f"use {file_name(f)}.yap" for f in list(range(spec["files"])) + ["report"]]
    (out / "world.yap").write_text("\n".join(world) + "\n")
    for f, lines in texts.items():
        (out / f"{file_name(f)}.yap").write_text("\n".join(l for l in lines).lstrip("\n") + "\n")
    (out / "run.sh").write_text("#!/bin/sh\nset -e\ncd \"$(dirname \"$0\")\"\n./yap world.yap world > build.log 2>/dev/null || { cat build.log; exit 1; }\n./world\n")


def c_ref_flat(e):
    if e[0] == "col":
        return f"{CTX['table']}_{e[1]}[id]"
    if e[0] == "sh":
        return f"{e[1]}_{e[2]}"
    return e[0]


CTX = {}


def c_stmts(stmts, helpers, indent, ref, inline):
    pad = "    " * indent
    lines = []
    for s in stmts:
        k = s[0]
        if k in ("set", "add", "sub"):
            op = {"set": "=", "add": "+=", "sub": "-="}[k]
            value = s[2]
            if k == "add" and value == ("num", MASK):
                op, value = "-=", ("num", 1)
            lines.append(f"{pad}{ref(s[1])} {op} {expr(value, ref, helpers, inline)};")
        elif k == "if":
            lines.append(f"{pad}if ({cond_text(s[1], ref, helpers, inline)}) {{")
            lines += c_stmts(s[2], helpers, indent + 1, ref, inline)
            if s[3]:
                lines.append(f"{pad}}} else {{")
                lines += c_stmts(s[3], helpers, indent + 1, ref, inline)
            lines.append(f"{pad}}}")
        elif k == "print":
            lines.append(f'{pad}std::printf("{s[1]} %u\\n", {expr(s[2], ref, helpers, inline)});')
    return lines


CPP_RUN = "#!/bin/sh\nset -e\ncd \"$(dirname \"$0\")\"\nmake -s -j8 world\n./world\n"
MAKEFILE = "CXX = clang++\nCXXFLAGS = -std=c++17 -O0 -w -MMD -MP\nSRC = $(wildcard *.cpp)\nOBJ = $(SRC:%.cpp=build/%.o)\n\nworld: $(OBJ)\n\t$(CXX) -o $@ $(OBJ)\n\nbuild/%.o: %.cpp | build\n\t$(CXX) $(CXXFLAGS) -c $< -o $@\n\nbuild:\n\tmkdir -p build\n\n-include $(OBJ:.o=.d)\n"


def emit_flat(spec, out):
    out = Path(out)
    if out.exists():
        shutil.rmtree(out)
    out.mkdir(parents=True)
    helpers = helper_map(spec)
    hdr = ["#pragma once", "#include <cstdint>", "#include <cstdio>", "", "using u32 = uint32_t;", f"constexpr u32 ROWS = {spec['rows']};", "extern u32 now;", ""]
    for g in spec["groups"]:
        hdr.append("extern u32 " + ", ".join(f"{g['name']}_{v}" for v in g["vars"]) + ";")
    for t in spec["tables"]:
        hdr.append("extern u32 " + ", ".join(f"{t['name']}_{c}[ROWS]" for c in t["cols"]) + ";")
    (out / "world.hpp").write_text("\n".join(hdr) + "\n")
    texts = {f: ['#include "world.hpp"', ""] for f in list(range(spec["files"])) + ["report"]}
    for g in spec["groups"]:
        f = g["file"] if g["file"] != "world" else "report"
        texts[f].append("u32 " + ", ".join(f"{g['name']}_{v}" for v in g["vars"]) + ";")
    tables = {t["name"]: t for t in spec["tables"]}
    seen = set()
    for r in spec["rules"]:
        lines = texts[r["file"]]
        if r["table"] and r["table"] not in seen:
            seen.add(r["table"])
            t = tables[r["table"]]
            lines.append("")
            lines.append("u32 " + ", ".join(f"{t['name']}_{c}[ROWS]" for c in t["cols"]) + ";")
        CTX["table"] = r["table"]
        note = f"// {r['event']}"
        if r["table"]:
            note += f" {r['table']}"
        if r["cond"]:
            note += f": {cond_text(r['cond'], yap_ref, helpers)}"
        if r["writes"]:
            note += " writes " + " ".join(r["writes"])
        lines += ["", note, f"void {r['name']}() {{"]
        inner = c_stmts(r["body"], helpers, 2 if r["table"] else 1, c_ref_flat, True)
        if r["cond"]:
            ind = 2 if r["table"] else 1
            inner = ["    " * ind + f"if ({cond_text(r['cond'], c_ref_flat, helpers)}) {{"] + ["    " + l for l in inner] + ["    " * ind + "}"]
        if r["table"]:
            lines.append("    for (u32 id = 0; id < ROWS; id++) {")
            lines += inner
            lines.append("    }")
        else:
            lines += inner
        lines.append("}")
    for f, lines in texts.items():
        (out / f"{file_name(f)}.cpp").write_text("\n".join(lines) + "\n")
    main = ['#include "world.hpp"', "", "u32 now;", ""]
    main += [f"void {r['name']}();" for r in spec["rules"]]
    for e in ("start", "tick", "end"):
        main += ["", f"static void (*const {e}_rules[])() = {{"] + [f"    {r['name']}," for r in spec["rules"] if r["event"] == e] + ["};"]
    main += ["", "int main() {", "    for (auto rule : start_rules) rule();", f"    for (now = 0; now < {spec['ticks']}; now++)", "        for (auto rule : tick_rules) rule();", "    for (auto rule : end_rules) rule();", "}"]
    (out / "rules.cpp").write_text("\n".join(main) + "\n")
    (out / "run.sh").write_text(CPP_RUN)
    (out / "Makefile").write_text(MAKEFILE)


METHODS = {"setup": "setup", "cool": "cool", "grow": "grow", "ship": "ship", "buy": "buy", "wear": "applyWear", "rest": "rest", "mix": "mix"}


def method(r, table):
    prefix = r["name"].removesuffix(table)
    return METHODS.get(prefix, prefix)


def cap(s):
    return s[0].upper() + s[1:]


def emit_conv(spec, out):
    out = Path(out)
    if out.exists():
        shutil.rmtree(out)
    out.mkdir(parents=True)
    helpers = helper_map(spec)
    form = ["#pragma once", "#include <cstdint>", ""]
    for h in spec["helpers"]:
        form.append(f"inline uint32_t {h['name']}(uint32_t x) {{ return x / {h['div']} + {h['add']}; }}")
    (out / "formulas.hpp").write_text("\n".join(form) + "\n")
    kinds = {}
    for g in spec["groups"]:
        kind = g["name"].rstrip("0123456789")
        kinds[kind] = g["vars"]
    shared_hdr = ["#pragma once", "#include <cstdint>", ""]
    for kind, vars_ in kinds.items():
        shared_hdr += [f"struct {cap(kind)} {{", "    " + "uint32_t " + ", ".join(f"{v} = 0" for v in vars_) + ";", "};", ""]
    (out / "shared.hpp").write_text("\n".join(shared_hdr))
    tables = {t["name"]: t for t in spec["tables"]}
    by_table = {}
    for r in spec["rules"]:
        if r["table"]:
            by_table.setdefault(r["table"], []).append(r)
    files = list(range(spec["files"]))
    world = ["#pragma once", "#include <cstdint>", "#include <vector>", '#include "shared.hpp"']
    world += [f'#include "{file_name(f)}.hpp"' for f in files]
    world += ["", "struct World {", "    uint32_t now = 0;"]
    for g in spec["groups"]:
        world.append(f"    {cap(g['name'].rstrip('0123456789'))} {g['name']};")
    for t in spec["tables"]:
        world.append(f"    std::vector<{cap(t['name'])}> {t['name']};")
    world += ["", "    World();", "    void start();", "    void tick();", "    void finish();", "    void report();"]
    for f in files:
        world += [f"    void start{cap(file_name(f))}();", f"    void tick{cap(file_name(f))}();", f"    void finish{cap(file_name(f))}();"]
    world += ["};"]
    (out / "world.hpp").write_text("\n".join(world) + "\n")

    def mref(e):
        if e[0] == "col":
            return e[1]
        if e[0] == "sh":
            return f"w.{e[1]}.{e[2]}"
        if e[0] == "now":
            return "w.now"
        return e[0]

    def wref(e):
        if e[0] == "sh":
            return f"{e[1]}.{e[2]}"
        return e[0]

    def needs(r):
        text = json.dumps([r["body"], r["cond"]])
        return '"sh"' in text or '"now"' in text, '"id"' in text

    for f in files:
        name = file_name(f)
        hpp = ["#pragma once", "#include <cstdint>", "", "struct World;", ""]
        cpp = [f'#include "{name}.hpp"', '#include "world.hpp"', '#include "formulas.hpp"', ""]
        ftables = [t for t in spec["tables"] if t["file"] == f]
        for t in ftables:
            hpp += [f"struct {cap(t['name'])} {{", "    uint32_t " + ", ".join(f"{c} = 0" for c in t["cols"]) + ";"]
            for r in by_table[t["name"]]:
                w, i = needs(r)
                if r["event"] == "end":
                    continue
                params = ", ".join(p for p, on in (("World& w", w), ("uint32_t id", i)) if on)
                hpp.append(f"    void {method(r, t['name'])}({params});")
                body = c_stmts(r["body"], helpers, 1, mref, False)
                if r["cond"]:
                    body = [f"    if ({cond_text(r['cond'], mref, helpers, False)}) {{"] + ["    " + l for l in body] + ["    }"]
                cpp += [f"void {cap(t['name'])}::{method(r, t['name'])}({params}) {{"] + body + ["}", ""]
            hpp += ["};", ""]
        (out / f"{name}.hpp").write_text("\n".join(hpp))
        for phase, phase_method in (("start", "start"), ("tick", "tick"), ("end", "finish")):
            cpp.append(f"void World::{phase_method}{cap(name)}() {{")
            for r in spec["rules"]:
                if r["file"] != f or r["event"] != phase:
                    continue
                if r["table"] is None:
                    body = c_stmts(r["body"], helpers, 1, wref, False)
                    if r["cond"]:
                        body = [f"    if ({cond_text(r['cond'], wref, helpers, False)}) {{"] + ["    " + l for l in body] + ["    }"]
                    cpp += body
                    continue
                t = r["table"]
                if phase == "end":
                    s = r["body"][0][2]
                    cpp.append(f"    for (const auto& r : {t}) audit.sum = {expr(s, lambda e: 'audit.sum' if e[0] == 'sh' else 'r.' + e[1], helpers, False)};")
                    continue
                w, i = needs(r)
                args = ", ".join(a for a, on in (("*this", w), ("i", i)) if on)
                method_name = method(r, t)
                if i:
                    cpp.append(f"    for (uint32_t i = 0; i < {t}.size(); i++) {t}[i].{method_name}({args});")
                else:
                    cpp.append(f"    for (auto& r : {t}) r.{method_name}({args});")
            cpp += ["}", ""]
        (out / f"{name}.cpp").write_text("\n".join(cpp))
    main = ['#include <cstdio>', '#include "world.hpp"', "", "World::World() {"]
    main += [f"    {t['name']}.resize({spec['rows']});" for t in spec["tables"]]
    main += ["}", "", "void World::start() {"] + [f"    start{cap(file_name(f))}();" for f in files] + ["}", ""]
    main += ["void World::tick() {"] + [f"    tick{cap(file_name(f))}();" for f in files] + ["}", ""]
    main += ["void World::finish() {"] + [f"    finish{cap(file_name(f))}();" for f in files] + ["    report();", "}", ""]
    rep = [r for r in spec["rules"] if r["name"] == "report"][0]
    main += ["void World::report() {"] + c_stmts(rep["body"], helpers, 1, wref, False) + ["}", ""]
    main += ["int main() {", "    static World world;", "    world.start();", f"    for (world.now = 0; world.now < {spec['ticks']}; world.now++) world.tick();", "    world.finish();", "}"]
    (out / "main.cpp").write_text("\n".join(main) + "\n")
    (out / "run.sh").write_text(CPP_RUN)
    (out / "Makefile").write_text(MAKEFILE)


def save(spec, path):
    Path(path).write_text(json.dumps(spec))


def load(path):
    spec = json.loads(Path(path).read_text())

    def fix(x):
        if isinstance(x, list):
            return tuple(fix(i) for i in x)
        return x
    for r in spec["rules"]:
        r["body"] = [fix(s) for s in r["body"]]
        r["body"] = [s if s[0] != "if" else (s[0], s[1], list(s[2]), list(s[3])) for s in r["body"]]
        r["cond"] = fix(r["cond"]) if r["cond"] else None
    return spec


def main():
    n = int(sys.argv[1])
    out = Path(sys.argv[2])
    spec = generate(n)
    out.mkdir(parents=True, exist_ok=True)
    save(spec, out / "spec.json")
    emit_yap(spec, out / "yap")
    emit_flat(spec, out / "flat")
    emit_conv(spec, out / "conv")
    (out / "expected.txt").write_text("\n".join(model(spec)) + "\n")
    print(f"{len(spec['rules'])} rules, {len(spec['tables'])} tables, {spec['files']} files")


if __name__ == "__main__":
    main()
