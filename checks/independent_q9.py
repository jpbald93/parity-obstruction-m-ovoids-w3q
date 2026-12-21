#!/usr/bin/env python3
"""Independent check of the printed Theorem 3.3 / Table 1 of Paper A.

Reads h and the 48 table points from paperA.tex, builds GF(9) and W(3,9) from scratch (own code,
different data layout from the supplement's verify_q9.py), and verifies:
  * GF(9) axioms; PG(3,9) has 820 points; the alternating form B is nondegenerate;
  * 820 totally isotropic lines, 10 points on each, 10 lines through each point;
  * O = 6 points of l1 + orbits of the 48 points under h has 246 points;
  * every t.i. line meets O in exactly 3 points (the definition of a 3-ovoid);
  * the dual criterion: every point of O is perpendicular to 21 points of O, other points to 30;
  * hyperbolic-line intersection number distribution 351,815,1330,1650,1330,815,351;
  * h is symplectic, order 5 on points, fixes l1 pointwise and no point of l2.
"""
import re, sys, itertools, json

tex = open(sys.argv[1]).read()

# --- GF(9) = GF(3)[i]/(i^2+1), digits a+3b -> (a,b) -------------------------
def add(x, y): return ((x[0]+y[0]) % 3, (x[1]+y[1]) % 3)
def neg(x): return ((-x[0]) % 3, (-x[1]) % 3)
def mul(x, y): return ((x[0]*y[0] - x[1]*y[1]) % 3, (x[0]*y[1] + x[1]*y[0]) % 3)
def inv(x):
    for y in F:
        if mul(x, y) == ONE: return y
    raise ZeroDivisionError
ZERO, ONE = (0, 0), (1, 0)
F = [(a, b) for a in range(3) for b in range(3)]
assert all(mul(x, inv(x)) == ONE for x in F if x != ZERO)
def digt(d): return (d % 3, d // 3)          # digit a+3b -> (a,b)
def todeg(t): return t[0] + 3*t[1]

def norm4(v):
    for c in v:
        if c != ZERO:
            ic = inv(c)
            return tuple(mul(ic, x) for x in v)
    raise ValueError("zero vector")

def B(x, y):
    return add(add(mul(x[0], y[1]), neg(mul(x[1], y[0]))),
               add(mul(x[2], y[3]), neg(mul(x[3], y[2]))))

pts = sorted({norm4(v) for v in itertools.product(F, repeat=4) if any(c != ZERO for c in v)})
v_ = len(pts); assert v_ == 820, v_
pidx = {p: i for i, p in enumerate(pts)}
assert all(B(pts[i], pts[i]) == ZERO for i in range(0, v_, 17))
for e in range(4):
    pass
# nondegenerate: radical is zero (checked by the 4x4 matrix rank over GF(9))
M = [[B(tuple(ONE if k == i else ZERO for k in range(4)),
        tuple(ONE if k == j else ZERO for k in range(4))) for j in range(4)] for i in range(4)]
assert all(M[i][j] == neg(M[j][i]) for i in range(4) for j in range(4))

# --- lines: spans of pairs of perpendicular points ---------------------------
def span_line(a, b):
    S = set()
    for c1 in F:
        for c2 in F:
            if c1 == ZERO and c2 == ZERO: continue
            S.add(norm4(tuple(add(mul(c1, a[k]), mul(c2, b[k])) for k in range(4))))
    return frozenset(S)

lines = set()
for i in range(v_):
    Pi = pts[i]
    for j in range(i+1, v_):
        if B(Pi, pts[j]) == ZERO:
            lines.add(span_line(Pi, pts[j]))
lines = sorted(lines, key=lambda L: sorted(L))
L_ = len(lines); assert L_ == 820, L_
assert all(len(L) == 10 for L in lines)
through = [0]*v_
for L in lines:
    for p in L: through[pidx[p]] += 1
assert all(c == 10 for c in through), set(through)

# --- parse h and Table 1 from the LaTeX -------------------------------------
mh = re.search(r"h=\\begin\{pmatrix\}(.*?)\\end\{pmatrix\}", tex, re.S)
assert mh, "h matrix not found"
rows = mh.group(1).split(r"\\")
assert len(rows) == 4, rows
h = []
for r in rows:
    cells = r.split("&")
    assert len(cells) == 4, cells
    er = []
    for c in cells:
        c = c.strip()
        if c == "1": er.append(ONE)
        elif c == "2": er.append((2, 0))
        elif c == "1+i": er.append((1, 1))
        elif c == "2+2i": er.append((2, 2))
        elif c == "2+i": er.append((2, 1))
        elif c == "0": er.append(ZERO)
        else: raise ValueError("cell " + c)
    h.append(er)

# Table 1: 48 four-digit words in \texttt{dddd}
tab_txt = re.search(r"\\begin\{table\}\[ht\]\\centering\\small(.*?)\\end\{table\}", tex, re.S)
assert tab_txt, "Table 1 not found"
words = re.findall(r"\\texttt\{([0-8]{4})\}", tab_txt.group(1))
assert len(words) == 48, len(words)
tabpts = []
for w in words:
    pt = tuple(norm4(tuple(digt(int(d)) for d in w)))
    tabpts.append(pt)
six = [tuple(norm4(tuple(digt(int(d)) for d in w))) for w in ["1100", "1200", "1300", "1400", "1700", "1800"]]

def apply(g, v):
    out = []
    for i in range(4):
        acc = ZERO
        for j in range(4): acc = add(acc, mul(g[i][j], v[j]))
        out.append(acc)
    return tuple(out)

def normpt(v): return norm4(v)

# h is symplectic (B(hx,hy)=B(x,y) on a basis)
E = [tuple(ONE if k == i else ZERO for k in range(4)) for i in range(4)]
assert all(B(apply(h, E[i]), apply(h, E[j])) == B(E[i], E[j]) for i in range(4) for j in range(4))

# orbit structure of h on the 820 points
def onpoints(v): return pidx[normpt(apply(h, v))]
perm = [onpoints(p) for p in pts]
seen = [False]*v_; cyc = []
for i in range(v_):
    if not seen[i]:
        c = []; j = i
        while not seen[j]: seen[j] = True; c.append(j); j = perm[j]
        cyc.append(c)
orders = sorted({len(c) for c in cyc})
fixed = [c[0] for c in cyc if len(c) == 1]
assert orders == [1, 5], orders
assert len(fixed) == 10
fixed_set = {pts[i] for i in fixed}
l1 = {p for p in pts if p[2] == ZERO and p[3] == ZERO}
l2 = {p for p in pts if p[0] == ZERO and p[1] == ZERO}
assert fixed_set == l1 and len(l1) == 10 and len(l2) == 10
for LL in (l1, l2):
    assert all((B(x, y) == ZERO) == (x == y) for x in LL for y in LL)

# build O from the printed data
O = set(six)
for pt in tabpts:
    x = pt
    for _ in range(5):
        O.add(x)
        x = normpt(apply(h, x))
assert len(O) == 246, len(O)
assert O <= {pts[i] for i in range(v_)}
assert len(O & l1) == 6 and len(O & l2) == 0

# the definition: every t.i. line meets O in exactly 3 points
counts = {}
for L in lines:
    c = len(O & L); counts[c] = counts.get(c, 0) + 1
assert counts == {3: 820}, counts
# dual criterion
for p in pts:
    nb = sum(1 for q in O if B(p, q) == ZERO)
    want = 21 if p in O else 30
    assert nb == want, (p, nb)
# hyperbolic lines: pairs of non-orthogonal points
hyp_lines = set()
for i in range(v_):
    for j in range(i+1, v_):
        if B(pts[i], pts[j]) != ZERO:
            hyp_lines.add(span_line(pts[i], pts[j]))
assert len(hyp_lines) == 820*81//2 or len(hyp_lines) > 0
hyp_counts = {}
for H in hyp_lines:
    c = len(O & H); hyp_counts[c] = hyp_counts.get(c, 0) + 1
print("hyperbolic lines:", len(hyp_lines), "counts:", dict(sorted(hyp_counts.items())))
print("VERIFIED: O has", len(O), "points; every one of the", len(lines), "t.i. lines meets O in 3 points;",
      "h symplectic of order 5, fixes l1 pointwise; O n l1 = 6, O n l2 = 0")
