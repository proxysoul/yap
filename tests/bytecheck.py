import struct, sys
from pathlib import Path

M32 = 0xFFFFFFFF
M64 = (1 << 64) - 1
TOP = ('top',)
TRAP_CONDS = (2, 8)


def sx(v, bits):
    return v - (1 << bits) if v & (1 << (bits - 1)) else v


def macho(data):
    magic, cpu, sub, ftype, ncmds, size, flags, _ = struct.unpack_from('<8I', data, 0)
    if magic != 0xFEEDFACF:
        raise SystemExit('not a 64-bit Mach-O')
    off, segs, text = 32, {}, None
    for _ in range(ncmds):
        cmd, csize = struct.unpack_from('<2I', data, off)
        if cmd == 0x19:
            name = data[off + 8:off + 24].rstrip(b'\0').decode()
            vmaddr, vmsize, fileoff, filesize, maxprot, initprot, nsects, sflags = struct.unpack_from('<4Q4I', data, off + 24)
            segs[name] = dict(vmaddr=vmaddr, vmsize=vmsize, initprot=initprot, maxprot=maxprot)
            for k in range(nsects):
                s = off + 72 + 80 * k
                if data[s:s + 16].rstrip(b'\0') == b'__text':
                    addr, ssize, soff = struct.unpack_from('<2QI', data, s + 32)
                    text = dict(addr=addr, size=ssize, offset=soff)
        off += csize
    return flags, segs, text


def val(lo, hi=None):
    return ('n', lo, lo if hi is None else hi)


def ptr(region, lo, hi=None, origin=None):
    return ('p', region, lo, lo if hi is None else hi, origin)


def join(a, b):
    if a == b:
        return a
    if a[0] == 'n' and b[0] == 'n':
        return val(min(a[1], b[1]), max(a[2], b[2]))
    if a[0] == 'p' and b[0] == 'p' and a[1] == b[1]:
        return ptr(a[1], min(a[2], b[2]), max(a[3], b[3]), a[4] if a[4] == b[4] else None)
    return TOP


def branch_target(i, w):
    if w & 0x7C000000 == 0x14000000:
        return i + sx(w & 0x3FFFFFF, 26)
    if w & 0xFF000010 == 0x54000000 or w & 0x7E000000 == 0x34000000:
        return i + sx((w >> 5) & 0x7FFFF, 19)
    if w & 0x7E000000 == 0x36000000:
        return i + sx((w >> 5) & 0x3FFF, 14)
    return None


def is_bl(w):
    return w & 0xFC000000 == 0x94000000


def is_b(w):
    return w & 0xFC000000 == 0x14000000


def is_ret(w):
    return w == 0xD65F03C0


def is_blr(w):
    return w & 0xFFFFFC1F == 0xD63F0000


def is_br(w):
    return w & 0xFFFFFC1F == 0xD61F0000


def is_svc(w):
    return w & 0xFFE0001F in (0xD4000001, 0xD4001001)


def store_kind(w):
    if w & 0x3B000000 == 0x39000000:
        return 'imm'
    if w & 0x3B200C00 == 0x38200800:
        return 'reg'
    if w & 0x3B200000 == 0x38000000:
        return 'unscaled'
    if w & 0x3A000000 == 0x28000000:
        return 'pair'
    return None


def access_size(w):
    size = 1 << (w >> 30)
    if w & 0x04000000:
        size = 1 << ((w >> 30) | (4 if (w >> 23) & 1 else 0))
    return size


def is_load(w):
    return (w >> 22) & 1


def written_regs(w):
    if is_b(w) or is_ret(w) or is_br(w) or w & 0xFF000010 == 0x54000000 or w & 0x7E000000 in (0x34000000, 0x36000000) or w == 0xD503201F:
        return ()
    if is_bl(w) or is_blr(w):
        return (30,)
    if is_svc(w):
        return (0, 1)
    k = store_kind(w)
    if k:
        out = []
        if k == 'pair':
            if is_load(w):
                out += [w & 31, (w >> 10) & 31]
            if (w >> 23) & 3 in (1, 3):
                out.append((w >> 5) & 31)
            return tuple(out)
        if is_load(w):
            out.append(w & 31)
        if k == 'unscaled' and (w >> 10) & 3 in (1, 3):
            out.append((w >> 5) & 31)
        return tuple(out)
    if w & 0x7F20001F in (0x6B00001F, 0x6B20001F) or w & 0x7F80001F == 0x7100001F or w & 0x7F80001F == 0x3100001F or w & 0x7F20001F == 0x2B00001F or w & 0x7F20001F == 0x6A00001F or w & 0x7F80001F == 0x7200001F:
        return ()
    if w & 0xFF000000 == 0x1E000000 or w & 0x7F000000 == 0x1E000000:
        fp_to_gp = (w >> 21) & 1 and ((w >> 16) & 0x1F) in (0x18, 0x06, 0x00, 0x10, 0x08) and not (w >> 10) & 0x3F
        return (w & 31,) if fp_to_gp else ()
    if w & 0x3B000000 == 0x1C000000:
        return ()
    return (w & 31,)


class State:
    __slots__ = ('regs', 'flags', 'cells', 'alias', 'rel')

    def __init__(self, regs=None, flags=None, cells=None, alias=None, rel=None):
        self.regs = dict(regs or {})
        self.flags = flags
        self.cells = dict(cells or {})
        self.alias = dict(alias or {})
        self.rel = dict(rel or {})

    def get(self, r):
        if r == 31:
            return val(0)
        return self.regs.get(r, TOP)

    def set(self, r, v):
        if r == 31:
            return
        if v == TOP:
            self.regs.pop(r, None)
        else:
            self.regs[r] = v
        self.alias.pop(r, None)
        self.rel.pop(r, None)
        if any(s == r for s, _ in self.rel.values()):
            self.rel = {d: (s, c) for d, (s, c) in self.rel.items() if s != r}
        if self.flags and self.flags[0] == r:
            self.flags = None

    def copy(self):
        return State(self.regs, self.flags, self.cells, self.alias, self.rel)

    def drop_cells(self, keep):
        for c in [c for c in self.cells if not keep(c)]:
            del self.cells[c]
        self.alias = {r: c for r, c in self.alias.items() if c in self.cells}

    def join(self, o):
        regs = {}
        for r in self.regs.keys() & o.regs.keys():
            j = join(self.regs[r], o.regs[r])
            if j != TOP:
                regs[r] = j
        cells = {}
        for c in self.cells.keys() & o.cells.keys():
            j = join(self.cells[c], o.cells[c])
            if j != TOP:
                cells[c] = j
        alias = {r: c for r, c in self.alias.items() if o.alias.get(r) == c and c in cells}
        rel = {r: x for r, x in self.rel.items() if o.rel.get(r) == x}
        return State(regs, self.flags if self.flags == o.flags else None, cells, alias, rel)

    def key(self):
        return (frozenset(self.regs.items()), self.flags, frozenset(self.cells.items()), frozenset(self.alias.items()), frozenset(self.rel.items()))


class Checker:
    def __init__(self, path):
        self.path = Path(path)
        data = self.path.read_bytes()
        self.mflags, self.segs, text = macho(data)
        self.words = list(struct.unpack_from('<%dI' % (text['size'] // 4), data, text['offset']))
        self.base = text['addr']
        self.dvm = self.segs['__DATA']['vmaddr']
        self.dsize = self.segs['__DATA']['vmsize']
        self.problems = {}
        self.stats = dict(memory=0, data=0, objects=0, stack=0, os=0, syscalls=0, calls=0, ffi=0, os_writes=0)
        self.escaped = None
        self.summaries = {}
        self.joins = set()
        self.entries = {0}
        self.callbacks = set()
        n = len(self.words)
        for i, w in enumerate(self.words):
            t = branch_target(i, w)
            if t is not None:
                self.joins.add(t)
                if is_bl(w):
                    self.entries.add(t)
            if w & 0x9F000000 == 0x10000000:
                imm = sx(((w >> 5) & 0x7FFFF) << 2 | ((w >> 29) & 3), 21)
                t = i + imm // 4
                if imm % 4 == 0 and 0 <= t < n:
                    self.callbacks.add(t)
                    self.joins.add(t)
        self.trap = self.find_trap()
        self.starts = self.object_starts()

    def indexed_soon(self, k, reg):
        w = self.words
        for j in range(k + 1, min(len(w), k + 5)):
            y = w[j]
            if y & 0xFFE0FC00 == 0x8B204000 and (y >> 5) & 31 == reg:
                return True
            if y & 0x3B200C00 == 0x38200800 and (y >> 5) & 31 == reg:
                return True
            if reg in written_regs(y):
                return False
        return False

    def object_starts(self):
        w = self.words
        starts = set()
        for k, x in enumerate(w):
            b = None
            if x & 0xFFC003E0 == 0x91000380:
                b = (x >> 10) & 0xFFF
            elif x & 0xFFC003E0 == 0x91400380:
                b = ((x >> 10) & 0xFFF) << 12
            elif x & 0xFFE0FFE0 == 0x8B000380:
                b = self.const_before(k, (x >> 16) & 31)
            if b is not None and self.indexed_soon(k, x & 31):
                starts.add(b)
        scaled = set()
        for x in w:
            if x & 0xFFE0E3E0 == 0x8B204380 and (x >> 10) & 7:
                scaled.add(x & 31)
                continue
            if x & 0xFFC00000 in (0xB9400000, 0xB9000000) and (x >> 5) & 31 in scaled:
                starts.add(((x >> 10) & 0xFFF) * 4)
            scaled -= set(written_regs(x))
        return sorted(starts)

    def const_before(self, k, m):
        w = self.words
        for j in range(k - 1, max(-1, k - 4), -1):
            y = w[j]
            if y & 0xFFE0001F == 0x52800000 | m:
                lo = (y >> 5) & 0xFFFF
                hi = (w[j + 1] >> 5) & 0xFFFF if w[j + 1] & 0xFFE0001F == 0x72A00000 | m else 0
                return lo | hi << 16
        return None

    def object_end(self, origin):
        import bisect
        k = bisect.bisect_right(self.starts, origin)
        return self.starts[k] if k < len(self.starts) else self.dsize

    def find_trap(self):
        counts = {}
        for i, w in enumerate(self.words):
            if w & 0xFF000010 == 0x54000000 and w & 15 in TRAP_CONDS:
                t = branch_target(i, w)
                counts[t] = counts.get(t, 0) + 1
        return max(counts, key=counts.get) if counts else -1

    def note(self, i, why):
        self.problems.setdefault(i, why)

    def local_base(self, i, reg):
        w = self.words
        cur = reg
        for k in range(i - 1, max(-1, i - 40), -1):
            x = w[k]
            if x & 31 != cur or not written_regs(x) or cur not in written_regs(x):
                continue
            if x & 0xFFE0FC00 == 0x8B204000:
                cur = (x >> 5) & 31
                continue
            if x & 0x7F800000 == 0x11000000 and (x >> 5) & 31 == 28:
                return ((x >> 10) & 0xFFF) << (12 if x & 0x400000 else 0)
            if x & 0x7F800000 == 0x11000000 and (x >> 5) & 31 == cur:
                continue
            if x & 0xFF20FC00 == 0x8B000000 and (x >> 5) & 31 == 28:
                return self.const_before(k, (x >> 16) & 31)
            return None
        return None

    def summary(self, entry, stack=()):
        if entry in self.summaries:
            return self.summaries[entry]
        if entry in stack:
            return None
        regs, slots, lo, ffi, svc_lo = set(), set(), None, False, None
        seen = set()
        todo = [entry]
        partial = False
        n = len(self.words)
        while todo:
            i = todo.pop()
            while 0 <= i < n and i not in seen:
                seen.add(i)
                w = self.words[i]
                regs.update(written_regs(w))
                if is_ret(w):
                    break
                if is_br(w):
                    lo, ffi = 0, True
                    regs.update(range(31))
                    break
                if is_bl(w):
                    s = self.summary(branch_target(i, w), stack + (entry,))
                    if s is None:
                        partial = True
                    else:
                        regs.update(s[0]); slots.update(s[1]); ffi = ffi or s[3]
                        if s[2] is not None:
                            lo = s[2] if lo is None else min(lo, s[2])
                        if s[4] is not None:
                            svc_lo = s[4] if svc_lo is None else min(svc_lo, s[4])
                    i += 1
                    continue
                if is_blr(w):
                    ffi = True
                    regs.update(list(range(19)) + [30])
                    i += 1
                    continue
                if is_svc(w):
                    svc_lo = 0
                    i += 1
                    continue
                k = store_kind(w)
                if k and not is_load(w):
                    rn = (w >> 5) & 31
                    if rn == 28 and k == 'imm':
                        size = access_size(w)
                        slots.add((((w >> 10) & 0xFFF) * size, size))
                    elif rn != 31:
                        b = self.local_base(i, rn) or 0
                        lo = b if lo is None else min(lo, b)
                t = branch_target(i, w)
                if is_b(w):
                    i = t
                    continue
                if t is not None:
                    todo.append(t)
                i += 1
        s = (frozenset(regs), frozenset(slots), lo, ffi, svc_lo)
        if not partial or not stack:
            self.summaries[entry] = s
        return s

    def callback_effect(self):
        regs, slots, lo = set(), set(), None
        for e in self.callbacks:
            s = self.summary(e)
            slots.update(s[1])
            if s[2] is not None:
                lo = s[2] if lo is None else min(lo, s[2])
        return slots, lo

    def apply_writes(self, st, slots, lo):
        def keep(c):
            off, size = c
            if lo is not None and off + size > lo:
                return False
            for so, ss in slots:
                if off < so + ss and so < off + size:
                    return False
            return True
        st.drop_cells(keep)

    def refine(self, st, cond):
        f = st.flags
        if not f:
            return
        r, c, wide = f
        v = st.get(r)
        if v == TOP:
            v = val(0, M64 if wide else M32)
        if v[0] != 'n':
            return
        lo, hi = v[1], v[2]
        if cond == 3:
            hi = min(hi, c - 1)
        elif cond == 2:
            lo = max(lo, c)
        elif cond == 9:
            hi = min(hi, c)
        elif cond == 8:
            lo = max(lo, c + 1)
        elif cond == 0:
            lo, hi = max(lo, c), min(hi, c)
        else:
            return
        if lo > hi:
            return 'dead'
        self.narrow(st, r, lo, hi)
        link = st.rel.get(r)
        if link:
            s, c = link
            sv = st.get(s)
            if sv[0] == 'n':
                slo, shi = max(sv[1], lo - c), min(sv[2], hi - c)
                if slo > shi:
                    return 'dead'
                self.narrow(st, s, slo, shi)

    def narrow(self, st, r, lo, hi):
        nv = val(lo, hi)
        cell = st.alias.get(r)
        st.regs[r] = nv
        if cell is not None and cell in st.cells:
            st.cells[cell] = nv

    def successors(self, i, w, st):
        t = branch_target(i, w)
        if is_bl(w):
            return [(i + 1, st)]
        if is_b(w):
            return [(t, st)]
        if w & 0xFF000010 == 0x54000000:
            cond = w & 15
            out = []
            for c, dest in ((cond, t), (cond ^ 1, i + 1)):
                s = st.copy()
                if self.refine(s, c) != 'dead':
                    out.append((dest, s))
            return out
        if w & 0x7E000000 == 0x34000000:
            r = w & 31
            zero, nonzero = st.copy(), st.copy()
            zero.set(r, val(0))
            v = st.get(r)
            if v[0] == 'n':
                nonzero.set(r, val(max(v[1], 1), v[2]))
            if w & 0x01000000:
                return [(t, nonzero), (i + 1, zero)]
            return [(t, zero), (i + 1, nonzero)]
        if w & 0x7E000000 == 0x36000000:
            return [(t, st), (i + 1, st)]
        if is_ret(w) or is_br(w):
            return []
        return [(i + 1, st)]

    def thresholds(self):
        if getattr(self, '_th', None) is None:
            th = set()
            w = self.words
            for k, x in enumerate(w):
                if x & 0x7F800000 == 0x52800000:
                    v = (x >> 5) & 0xFFFF
                    if k + 1 < len(w) and w[k + 1] & 0xFFE0001F == 0x72A00000 | (x & 31):
                        v |= ((w[k + 1] >> 5) & 0xFFFF) << 16
                    th.update((v - 1, v, v + 1))
                if x & 0x7F80001F == 0x7100001F:
                    v = ((x >> 10) & 0xFFF) << (12 if x & 0x400000 else 0)
                    th.update((v - 1, v, v + 1))
            self._th = sorted(th)
        return self._th

    def up(self, v):
        for t in self.thresholds():
            if t >= v:
                return t
        return M32

    def widen_val(self, o, v):
        if o == v:
            return v
        if v[0] == 'n' and o[0] == 'n':
            return val(v[1] if v[1] >= o[1] else 0, v[2] if v[2] <= o[2] else self.up(v[2]))
        if v[0] == 'p' and o[0] == 'p' and v[1] == o[1]:
            return ptr(v[1], v[2] if v[2] >= o[2] else -(1 << 40), v[3] if v[3] <= o[3] else 1 << 40, v[4] if v[4] == o[4] else None)
        return TOP

    def widen(self, old, new):
        regs = {}
        for r, v in new.regs.items():
            if r in old.regs:
                x = self.widen_val(old.regs[r], v)
                if x != TOP:
                    regs[r] = x
        cells = {}
        for c, v in new.cells.items():
            if c in old.cells:
                x = self.widen_val(old.cells[c], v)
                if x != TOP:
                    cells[c] = x
        alias = {r: c for r, c in new.alias.items() if c in cells and r in regs}
        rel = {r: x for r, x in new.rel.items() if old.rel.get(r) == x and r in regs and x[0] in regs}
        return State(regs, new.flags, cells, alias, rel)

    def run(self):
        segs = self.segs
        for name, s in segs.items():
            if s['initprot'] & 2 and s['initprot'] & 4:
                self.note(-1, 'segment %s is writable and executable' % name)
        if segs['__DATA']['initprot'] & 4:
            self.note(-2, '__DATA is executable')
        if segs['__TEXT']['initprot'] & 2:
            self.note(-3, '__TEXT is writable')
        if not self.mflags & 0x200000:
            self.note(-4, 'not position independent')
        self.async_slots, self.async_lo = self.callback_effect()
        for _ in range(4):
            before = self.escaped
            self.pass_once()
            if self.escaped == before:
                break
        return self.problems

    def pass_once(self):
        self.problems = {k: v for k, v in self.problems.items() if k < 0}
        for k in self.stats:
            self.stats[k] = 0
        n = len(self.words)
        states = {e: State() for e in self.entries | self.callbacks}
        visits = {}
        work = list(states)
        self.reached = set()
        self.final = {}
        while work:
            i = work.pop()
            st = states[i]
            while 0 <= i < n:
                visits[i] = visits.get(i, 0) + 1
                self.reached.add(i)
                w = self.words[i]
                idiom = self.idiom(i, st)
                if idiom:
                    ni, nst = idiom
                    edges = [(ni, nst)]
                elif is_svc(w) and st.get(16) == val(1):
                    self.stats['syscalls'] += 1
                    break
                else:
                    nst = self.step(i, w, st.copy())
                    if is_bl(w):
                        t = branch_target(i, w)
                        callee = st.copy()
                        callee.set(30, TOP)
                        self.flow(states, visits, work, i, t, callee)
                    edges = self.successors(i, w, nst)
                if len(edges) == 1 and edges[0][0] not in self.joins and edges[0][0] not in states and 0 <= edges[0][0] < n and visits.get(edges[0][0], 0) < 200:
                    i, st = edges[0]
                    continue
                for t, est in edges:
                    self.flow(states, visits, work, i, t, est)
                break
        self.stats['reached'] = len(self.reached)

    def flow(self, states, visits, work, i, t, est):
        if not 0 <= t < len(self.words):
            self.note(i, 'branch to 0x%x leaves the code' % (t * 4))
            return
        old = states.get(t)
        new = est if old is None else old.join(est)
        if old is not None and t <= i and visits.get(t, 0) > 8:
            new = self.widen(old, new)
        if old is None or new.key() != old.key():
            states[t] = new
            work.append(t)

    def access(self, i, st, base, lo, hi, size, store):
        self.stats['memory'] += 1
        if base[0] == 'p' and base[1] == 'data':
            a, b = base[2] + lo, base[3] + hi + size
            origin = base[4]
            if origin == 'idx':
                origin = lo if lo == hi else None
            if origin is not None and not (origin <= a and b <= self.object_end(origin)):
                self.note(i, '%s data+%d..%d leaves the object at data+%d..%d' % ('store at' if store else 'load at', a, b, origin, self.object_end(origin)))
            elif a >= 0 and b <= self.dsize:
                self.stats['data'] += 1
                if origin is not None:
                    self.stats['objects'] += 1
            else:
                self.note(i, '%s data+%d..%d is outside the %d-byte data segment' % ('store at' if store else 'load at', a, b, self.dsize))
            if store:
                st.drop_cells(lambda c: c[0] + c[1] <= a or c[0] >= b)
        elif base[0] == 'p' and base[1] == 'abs':
            a, b = base[2] + lo, base[3] + hi + size
            if a >= self.dvm and b <= self.dvm + self.dsize:
                self.stats['data'] += 1
            else:
                self.note(i, 'absolute address 0x%x..0x%x is outside the data segment' % (a, b))
            if store:
                st.drop_cells(lambda c: c[0] + c[1] <= a - self.dvm or c[0] >= b - self.dvm)
        elif base[0] == 'p' and base[1] == 'stack':
            self.stats['stack'] += 1
        elif base[0] == 'p' and base[1] == 'os' and not store:
            self.stats['os'] += 1
        else:
            self.note(i, '%s through a register whose target is not proven' % ('store' if store else 'load'))
            if store:
                st.cells.clear()
                st.alias.clear()

    def addr(self, st, r):
        if r == 31:
            return ptr('stack', 0)
        if r == 28:
            return ptr('data', 0)
        return st.get(r)

    def call_effect(self, st, ffi):
        if ffi:
            for r in range(8):
                v = st.get(r)
                if v[0] == 'p' and v[1] == 'data':
                    self.escaped = v[2] if self.escaped is None else min(self.escaped, v[2])
            for r in list(range(19)) + [30]:
                st.set(r, TOP)
            lo = self.escaped
            if self.async_lo is not None:
                lo = self.async_lo if lo is None else min(lo, self.async_lo)
            self.apply_writes(st, self.async_slots, lo)
        st.flags = None

    def step(self, i, w, st):
        rd, rn = w & 31, (w >> 5) & 31
        if is_svc(w):
            self.stats['syscalls'] += 1
            lo = None
            for r in range(6):
                v = st.get(r)
                if v[0] == 'p' and v[1] == 'data':
                    lo = v[2] if lo is None else min(lo, v[2])
            self.apply_writes(st, (), lo)
            st.set(0, TOP)
            st.set(1, TOP)
            st.flags = None
            return st
        if is_blr(w):
            self.stats['ffi'] += 1
            if rn not in (16, 17):
                self.note(i, 'indirect call through x%d' % rn)
            self.call_effect(st, True)
            return st
        if is_bl(w):
            self.stats['calls'] += 1
            s = self.summary(branch_target(i, w))
            for r in s[0]:
                st.set(r, TOP)
            st.set(30, TOP)
            self.apply_writes(st, s[1], s[2])
            if s[4] is not None:
                self.apply_writes(st, (), s[4])
            if s[3]:
                self.call_effect(st, True)
            st.flags = None
            return st
        if is_b(w) or w & 0xFF000010 == 0x54000000 or w & 0x7E000000 in (0x34000000, 0x36000000) or is_ret(w) or is_br(w) or w == 0xD503201F:
            if is_br(w):
                self.note(i, 'indirect jump through x%d' % rn)
            return st
        if w & 0x7F800000 in (0x52800000, 0x12800000, 0x72800000):
            hw = (w >> 21) & 3
            imm = ((w >> 5) & 0xFFFF) << (16 * hw)
            mask = M64 if w >> 31 else M32
            if w & 0x7F800000 == 0x52800000:
                st.set(rd, val(imm))
            elif w & 0x7F800000 == 0x12800000:
                st.set(rd, val(~imm & mask))
            else:
                v = st.get(rd)
                st.set(rd, val((v[1] & ~(0xFFFF << (16 * hw)) & mask) | imm) if v[0] == 'n' and v[1] == v[2] else TOP)
            return st
        if w & 0x7FE0FFE0 == 0x2A0003E0:
            rm = (w >> 16) & 31
            v = st.get(rm)
            a = st.alias.get(rm)
            st.set(rd, v if (v[0] == 'n' or w >> 31) else TOP)
            if a is not None and v[0] == 'n':
                st.alias[rd] = a
            return st
        if w & 0x9F000000 == 0x90000000:
            imm = sx(((w >> 5) & 0x7FFFF) << 2 | ((w >> 29) & 3), 21) << 12
            st.set(rd, ptr('abs', ((self.base + i * 4) & ~0xFFF) + imm))
            return st
        if w & 0x9F000000 == 0x10000000:
            st.set(rd, TOP)
            return st
        if w & 0x1F000000 == 0x11000000:
            sub, sets, wide = (w >> 30) & 1, (w >> 29) & 1, w >> 31
            imm = ((w >> 10) & 0xFFF) << (12 if w & 0x400000 else 0)
            if sets and rd == 31:
                st.flags = (rn, imm, wide) if sub else None
                return st
            src = self.addr(st, rn) if rn in (28, 31) else st.get(rn)
            res = TOP
            link = None
            if src[0] == 'n':
                lo, hi = (src[1] - imm, src[2] - imm) if sub else (src[1] + imm, src[2] + imm)
                if 0 <= lo and hi <= (M64 if wide else M32):
                    res = val(lo, hi)
                    if rd != rn and not sets:
                        link = (rn, -imm if sub else imm)
            elif src[0] == 'p' and wide:
                origin = src[4]
                if rn == 28 and not sub:
                    origin = imm
                res = ptr(src[1], src[2] - imm, src[3] - imm, origin) if sub else ptr(src[1], src[2] + imm, src[3] + imm, origin)
            st.set(rd, res)
            if link:
                st.rel[rd] = link
            if sets:
                st.flags = None
            return st
        if w & 0x1F200000 in (0x0B000000, 0x0B200000):
            sub, sets, wide = (w >> 30) & 1, (w >> 29) & 1, w >> 31
            rm = (w >> 16) & 31
            a = self.addr(st, rn) if rn == 28 else st.get(rn)
            b = st.get(rm)
            if w & 0x00200000:
                amt = (w >> 10) & 7
                opt = (w >> 13) & 7
                if b[0] == 'n' and opt == 2:
                    b = val(b[1] & M32, b[2] & M32) if b[2] <= M32 else val(0, M32)
            else:
                amt = (w >> 10) & 63 if not (w >> 22) & 3 else None
            if sets and rd == 31:
                st.flags = (rn, b[1], wide) if sub and b[0] == 'n' and b[1] == b[2] and amt == 0 else None
                return st
            res = TOP
            if amt is not None and b[0] == 'n':
                blo, bhi = b[1] << amt, b[2] << amt
                limit = M64 if wide else M32
                if a[0] == 'n' and not sub and a[2] + bhi <= limit:
                    res = val(a[1] + blo, a[2] + bhi)
                elif a[0] == 'n' and sub and a[1] - bhi >= 0:
                    res = val(a[1] - bhi, a[2] - blo)
                elif a[0] == 'p' and wide and not sub:
                    origin = blo if rn == 28 and blo == bhi else a[4]
                    if rn == 28 and w & 0x00200000 and amt:
                        origin = 'idx'
                    res = ptr(a[1], a[2] + blo, a[3] + bhi, origin)
            st.set(rd, res)
            if sets:
                st.flags = None
            return st
        if w & 0x1F800000 == 0x12000000:
            opc = (w >> 29) & 3
            n_, immr, imms = (w >> 22) & 1, (w >> 16) & 63, (w >> 10) & 63
            if opc == 3 and rd == 31:
                st.flags = None
                return st
            if opc in (0, 3) and immr == 0 and imms < 31 and n_ == 0:
                st.set(rd, val(0, (1 << (imms + 1)) - 1))
            else:
                st.set(rd, TOP)
            if opc == 3:
                st.flags = None
            return st
        if w & 0x1F800000 == 0x13000000:
            opc = (w >> 29) & 3
            immr, imms = (w >> 16) & 63, (w >> 10) & 63
            wide = w >> 31
            bits = 64 if wide else 32
            src = st.get(rn)
            if src == TOP and not wide:
                src = val(0, M32)
            res = TOP
            if opc == 2 and src[0] == 'n':
                if imms == bits - 1:
                    res = val(src[1] >> immr, src[2] >> immr)
                elif imms + 1 == immr:
                    sh = bits - immr
                    if src[2] << sh <= (M64 if wide else M32):
                        res = val(src[1] << sh, src[2] << sh)
                elif immr == 0:
                    res = val(0, (1 << (imms + 1)) - 1)
            st.set(rd, res)
            return st
        if w & 0x7FE0FC00 in (0x1AC00800, 0x1AC02400, 0x1AC02800):
            a = st.get(rn)
            if a == TOP and not w >> 31:
                a = val(0, M32)
            st.set(rd, val(0, a[2]) if a[0] == 'n' else TOP)
            return st
        if w & 0x7FE08000 == 0x1B008000:
            ra, rm = (w >> 10) & 31, (w >> 16) & 31
            a, m, n = st.get(ra), st.get(rm), st.get(rn)
            ok = a[0] == 'n' and m[0] == 'n' and n[0] == 'n' and m[2] * n[2] <= a[1]
            st.set(rd, val(0, a[2]) if ok else TOP)
            return st
        k = store_kind(w)
        if k == 'imm':
            size = access_size(w)
            off = ((w >> 10) & 0xFFF) * size
            load = is_load(w)
            if w & 0x04000000 and load:
                load = 1
            base = self.addr(st, rn)
            if not load and w & 0x04000000 == 0 and (w >> 22) & 3 == 0:
                load = 0
            self.access(i, st, base, off, off, size, not load)
            if load and not w & 0x04000000:
                if rn == 28 and (off, size) in st.cells:
                    st.set(rd, st.cells[(off, size)])
                    if size == 4:
                        st.alias[rd] = (off, size)
                elif size == 8 and base[0] == 'p' and base[1] in ('data', 'os', 'abs'):
                    st.set(rd, ptr('os', 0))
                elif size == 1:
                    st.set(rd, val(0, 255))
                elif size == 2:
                    st.set(rd, val(0, 65535))
                elif rn == 28 and size == 4:
                    st.set(rd, val(0, M32))
                    st.cells[(off, size)] = val(0, M32)
                    st.alias[rd] = (off, size)
                else:
                    st.set(rd, TOP)
            elif not load and not w & 0x04000000 and rn == 28 and size in (4, 8):
                v = st.get(rd)
                if v != TOP:
                    st.cells[(off, size)] = v
                    if size == 4:
                        st.alias[rd] = (off, size)
            return st
        if k == 'reg':
            size = 1 << (w >> 30)
            rm = (w >> 16) & 31
            scale = size if (w >> 12) & 1 else 1
            load = is_load(w)
            base = self.addr(st, rn)
            idx = st.get(rm)
            if idx[0] == 'n':
                self.access(i, st, base, idx[1] * scale, idx[2] * scale, size, not load)
            elif base[0] == 'p' and base[1] == 'os' and load:
                self.stats['memory'] += 1
                self.stats['os'] += 1
            else:
                self.stats['memory'] += 1
                self.note(i, '%s with an index that has no proven bound' % ('load' if load else 'store'))
                if not load:
                    if base[0] == 'p' and base[1] == 'data':
                        st.drop_cells(lambda c: c[0] + c[1] <= base[2])
                    else:
                        st.cells.clear()
                        st.alias.clear()
            if load:
                if base[0] == 'p' and base[1] in ('os', 'data') and size == 8:
                    st.set(rd, ptr('os', 0))
                elif size == 1:
                    st.set(rd, val(0, 255))
                elif size == 2:
                    st.set(rd, val(0, 65535))
                else:
                    st.set(rd, TOP)
            return st
        if k == 'unscaled':
            size = 1 << (w >> 30)
            kind = (w >> 10) & 3
            imm = sx((w >> 12) & 0x1FF, 9)
            load = is_load(w)
            base = self.addr(st, rn)
            off = 0 if kind == 1 else imm
            self.access(i, st, base, off, off, size, not load)
            if kind in (1, 3) and rn not in (28, 31):
                st.set(rn, ptr(base[1], base[2] + imm, base[3] + imm, base[4]) if base[0] == 'p' else TOP)
            if load:
                st.set(rd, val(0, 255) if size == 1 else TOP)
            return st
        if k == 'pair':
            base = self.addr(st, rn)
            load = is_load(w)
            size = 4 << (w >> 31)
            imm = sx((w >> 15) & 0x7F, 7) * size
            self.access(i, st, base, imm, imm + size, size, not load)
            if load:
                st.set(rd, TOP)
                st.set((w >> 10) & 31, TOP)
            return st
        if w & 0x3B000000 == 0x1C000000 or w & 0xFF000000 == 0x1E000000 or w & 0x7F000000 == 0x1E000000:
            for r in written_regs(w):
                st.set(r, TOP)
            return st
        for r in written_regs(w):
            st.set(r, TOP)
        st.flags = None
        return st

    COPY_LOOP = [0x340000AD, 0x3840160F, 0x3800156F, 0x710005AD, 0x54FFFFA1]
    AUDIO_FILL = [0xF94006CC, 0x2A1403ED, 0xAA1503EE, 0x340000AD, 0x384015CF, 0x3800158F, 0x710005AD, 0x54FFFFA1, 0xB90012D4]

    def bound_of(self, i, reg, back=40):
        w = self.words
        for k in range(i - 1, max(0, i - back), -1):
            x = w[k]
            if reg in written_regs(x) or k + 1 in self.joins and k + 1 != i:
                return None
            if x & 0xFF00001F == 0x54000008 and k >= 1 and branch_target(k, x) == self.trap:
                c = w[k - 1]
                if c & 0x7F20001F == 0x6B00001F and (c >> 5) & 31 == reg and (c >> 16) & 31 == 17:
                    for j in range(k - 2, max(0, k - 5), -1):
                        y = w[j]
                        if y & 0xFFE0001F == 0x52800011:
                            lo = (y >> 5) & 0xFFFF
                            hi = (w[j + 1] >> 5) & 0xFFFF if w[j + 1] & 0xFFE0001F == 0x72A00011 else 0
                            return lo | hi << 16
                if c & 0x7F80001F == 0x7100001F and (c >> 5) & 31 == reg:
                    return ((c >> 10) & 0xFFF) << (12 if c & 0x400000 else 0)
        return None

    def guarded(self, i, preg, store):
        w = self.words
        x = w[i]
        if x & 0x3B200C00 != 0x38000400 or sx((x >> 12) & 0x1FF, 9) != 1 << (x >> 30):
            return None
        back = None
        for k in range(i + 1, min(len(w), i + 8)):
            y = w[k]
            if y & 0xFF00001F == 0x54000001 and sx((y >> 5) & 0x7FFFF, 19) < 0:
                back = k
                break
        if back is None or back < 1:
            return None
        start = back + sx((w[back] >> 5) & 0x7FFFF, 19)
        dec = w[back - 1]
        if start > i or dec & 0xFFFFFC00 != 0x71000400 or (dec >> 5) & 31 != dec & 31:
            return None
        count = dec & 31
        for k in range(start, back - 1):
            if k != i and (count in written_regs(w[k]) or preg in written_regs(w[k]) and not (w[k] & 0x3B200C00 == 0x38000400 and (w[k] >> 5) & 31 == preg)):
                return None
        pre = start
        if w[start - 1] & 0x7F00001F == 0x34000000 | count and branch_target(start - 1, w[start - 1]) == back + 1:
            nonzero = True
            pre = start - 1
        else:
            nonzero = False
        for k in range(pre - 1, max(0, pre - 24), -1):
            if nonzero:
                break
            y = w[k]
            if count in written_regs(y):
                if y & 0x7F800000 == 0x52800000 and (y >> 5) & 0xFFFF:
                    nonzero = True
                    break
                return None
            if k in self.joins:
                return None
        cur, add_reg, base = preg, None, None
        for k in range(pre - 1, max(0, pre - 16), -1):
            y = w[k]
            if y & 31 != cur or cur not in written_regs(y):
                continue
            if y & 0x9F000000 == 0x10000000:
                return 'literal' if not store else None
            if y & 0xFFE0FC00 == 0x8B204000 and add_reg is None:
                add_reg = (y >> 16) & 31
                cur = (y >> 5) & 31
                continue
            if y & 0xFFC003E0 == 0x91000380:
                base = (y >> 10) & 0xFFF
                break
            if y & 0xFFE0FFE0 == 0x8B000380:
                base = self.const_before(k, (y >> 16) & 31)
                break
            return None
        if base is None or add_reg is None or not nonzero:
            return None
        lim_a = self.bound_of(pre, add_reg, 24)
        if lim_a is None or lim_a >= 1 << 31:
            return None
        for k in range(pre - 1, max(0, pre - 24), -1):
            y = w[k]
            if y & 0xFF00001F == 0x54000008 and branch_target(k, y) == self.trap:
                c = w[k - 1]
                if c & 0x7F20001F == 0x6B00001F and (c >> 16) & 31 == 17:
                    s = (c >> 5) & 31
                    lim = self.bound_of(k + 1, s, 3)
                    if lim is None:
                        return None
                    for j in range(k - 2, max(0, k - 8), -1):
                        z = w[j]
                        if z & 0xFFE0FC00 == 0x0B000000 and z & 31 == s:
                            if {(z >> 5) & 31, (z >> 16) & 31} == {add_reg, count}:
                                return (base, base + lim)
                            return None
                    return None
        return None

    def down_guard(self, i, ireg):
        w = self.words
        start = None
        for k in range(i + 1, min(len(w), i + 8)):
            x = w[k]
            if x & 0x7E000000 == 0x34000000 and sx((x >> 5) & 0x7FFFF, 19) < 0:
                start = k + sx((x >> 5) & 0x7FFFF, 19)
                break
        if start is None or start > i:
            return None
        if w[start] != 0x51000400 | (ireg << 5) | ireg:
            return None
        for k in range(start + 1, i):
            x = w[k]
            if ireg in written_regs(x):
                return None
        return self.bound_of(start, ireg, 12)

    def idiom(self, i, st):
        w = self.words
        x = w[i]
        if w[i:i + len(self.AUDIO_FILL)] == self.AUDIO_FILL:
            v = st.get(20)
            if v[0] == 'n' and v[2] <= 32768 and st.get(22)[0] == 'p' and st.get(22)[1] == 'os':
                self.stats['memory'] += 4
                self.stats['os_writes'] += 2
                self.stats['os'] += 2
                st = st.copy()
                for r in (12, 13, 14, 15):
                    st.set(r, TOP)
                st.flags = None
                return i + len(self.AUDIO_FILL), st
        post = x & 0x3B200C00 == 0x38000400
        idx = x & 0x3B200C00 == 0x38200800
        if idx:
            ireg = (x >> 16) & 31
            base = st.get((x >> 5) & 31)
            if st.get(ireg) == TOP and base[0] == 'p' and base[1] == 'data':
                lim = self.down_guard(i, ireg)
                if lim is not None:
                    st = st.copy()
                    self.access(i, st, base, 0, lim - 1, 1 << (x >> 30), not is_load(x))
                    if is_load(x):
                        st.set(x & 31, TOP)
                    return i + 1, st
        if post or idx:
            store = not is_load(x)
            preg = (x >> 5) & 31
            if preg not in (28, 31):
                here = st.get(preg)
                index = st.get((x >> 16) & 31) if idx else None
                if post:
                    span = self.guarded(i, preg, store)
                    if span is not None:
                        st = st.copy()
                        self.stats['memory'] += 1
                        if span == 'literal':
                            self.stats['os'] += 1
                        elif span[1] <= self.object_end(span[0]):
                            self.stats['data'] += 1
                            self.stats['objects'] += 1
                            st.drop_cells(lambda c: c[0] + c[1] <= span[0] or c[0] >= span[1])
                        else:
                            self.note(i, 'guarded loop reaches data+%d, past its object at data+%d..%d' % (span[1], span[0], self.object_end(span[0])))
                        if is_load(x):
                            st.set(x & 31, TOP)
                        if post:
                            st.set(preg, TOP)
                        return i + 1, st
        if w[i:i + 5] == self.COPY_LOOP:
            lim_dst = self.bound_of(i, 14)
            lim_src = self.bound_of(i, 15)
            dst, src = st.get(11), st.get(16)
            if dst[0] == 'p' and src[0] == 'p' and lim_dst is not None and lim_src is not None:
                st = st.copy()
                for b, lim, store in ((dst, lim_dst, True), (src, lim_src, False)):
                    self.stats['memory'] += 1
                    db = self.local_base(i, 11 if store else 16)
                    if db is not None and db + lim <= self.object_end(db):
                        self.stats['data'] += 1
                        self.stats['objects'] += 1
                        if store:
                            st.drop_cells(lambda c: c[0] + c[1] <= db or c[0] >= db + lim)
                    else:
                        self.note(i, 'copy loop range not proven')
                for r in (11, 13, 15, 16):
                    st.set(r, TOP)
                st.flags = None
                return i + 5, st
        return None


def check(path):
    c = Checker(path)
    probs = c.run()
    return c, probs


if __name__ == '__main__':
    total = 0
    for p in sys.argv[1:]:
        c, probs = check(p)
        total += len(probs)
        s = c.stats
        print('%-10s %6d instr (%d reached)  %7d memory ops: %7d in data (%d inside their object)  %5d stack  %5d OS reads  %d OS buffer writes  %4d syscalls  %4d calls  %4d OS calls  -> %d unproven' % (Path(p).name, len(c.words), s['reached'], s['memory'], s['data'], s['objects'], s['stack'], s['os'], s['os_writes'], s['syscalls'], s['calls'], s['ffi'], len(probs)))
        for i in sorted(probs)[:8]:
            print('    +0x%x: %s (0x%08x)' % (i * 4, probs[i], c.words[i] if i >= 0 else 0))
    sys.exit(1 if total else 0)
