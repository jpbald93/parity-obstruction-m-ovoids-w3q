#!/usr/bin/env python3
"""Independent re-implementation of the Paper A rank and parity checks.

Own code (no import of the supplement). For W(3,q):
  * builds PG(3,q) points, the alternating form B, the perp relation, t.i. lines;
  * checks Lemma 2.1(a),(b) on all pairs (small q) / samples;
  * computes rank2(N) (line-point incidence) and rank2(A) (collinearity rows X_P) by GF(2) elimination;
  * checks the Cor 2.11 formulas and condition (R): rank2(A) = v - rank2(N) + 1;
For q = 3 enumerates all 2^16 elements of S = span{X_P} and reproduces Example 2.13 exactly;
for q = 5,7,11,13 samples random elements of S and checks the mod-4 rule and even intersections.
Usage: python3 independent_ranks.py [primes...]   (default 3 5 7 11 13 17 19; '9' for GF(9)).
"""
import sys, itertools, random, time

def norm(v, q):
    for c in v:
        if c % q: 
            ic = pow(c, q-2, q); return tuple((x*ic) % q for x in v)
    raise ValueError

def build(q):
    pts = [v for v in itertools.product(range(q), repeat=4)
           if any(v) and next(x for x in v if x) == 1]
    v = len(pts); assert v == (q+1)*(q*q+1), (q, v)
    B = lambda x, y: (x[0]*y[1] - x[1]*y[0] + x[2]*y[3] - x[3]*y[2]) % q
    idx = {p: i for i, p in enumerate(pts)}
    perp = [0]*v
    for i in range(v):
        m = 0
        pi = pts[i]
        for j in range(v):
            if B(pi, pts[j]) == 0: m |= 1 << j
        perp[i] = m
    assert all((perp[i] >> i) & 1 and perp[i].bit_count() == q*q + q + 1 for i in range(v))
    assert all(((perp[i] >> j) & 1) == ((perp[j] >> i) & 1) for i in range(0, v, max(1, v//80)) for j in range(0, v, max(1, v//80)))
    lines = set()
    for i in range(v):
        m = perp[i] & ~(1 << i)
        while m:
            j = (m & -m).bit_length() - 1
            L = perp[i] & perp[j]      # span of P,Q = intersection of the two perp hyperplanes
            lines.add(L); m &= ~L
    lines = sorted(lines)
    assert len(lines) == v and all(L.bit_count() == q+1 for L in lines)
    # independent validation that a sample of these lines is the projective span of two of its points
    rng = random.Random(1)
    for L in rng.sample(lines, min(40, len(lines))):
        mem = [i for i in range(v) if (L >> i) & 1]
        i, j = mem[0], mem[1]
        span = set()
        for a in range(q):
            for b in range(q):
                if a or b:
                    span.add(idx[norm(tuple((a*pts[i][k] + b*pts[j][k]) % q for k in range(4)), q)])
        assert span == set(mem), (q, i, j)
    X = [perp[i] & ~(1 << i) for i in range(v)]
    # Lemma 2.1(a),(b) on samples
    step = max(1, v//150)
    assert all((X[i] & L).bit_count() in (1, q) for i in range(0, v, step) for L in lines)
    assert all((X[i] & X[j]).bit_count() == (q-1 if (perp[i] >> j) & 1 else q+1)
               for i in range(0, v, step) for j in range(0, v, step) if i != j)
    return pts, perp, lines, X

def rank2(rows):
    basis = {}
    for v in rows:
        while v:
            h = v.bit_length() - 1
            if h in basis: v ^= basis[h]
            else: basis[h] = v; break
    return len(basis)

def independent_basis(rows):
    # returns a reduced basis list (for enumeration of spans)
    basis = {}
    for x in rows:
        v = x
        while v:
            h = v.bit_length() - 1
            if h in basis: v ^= basis[h]
            else: basis[h] = v; break
    return list(basis.values())

def main(primes):
    random.seed(2)
    for q in primes:
        t0 = time.time()
        if q == 9:
            # GF(9) = GF(3)[i]/(i^2+1)
            def addf(x, y): return ((x[0]+y[0]) % 3, (x[1]+y[1]) % 3)
            def negf(x): return ((-x[0]) % 3, (-x[1]) % 3)
            def mulf(x, y): return ((x[0]*y[0]-x[1]*y[1]) % 3, (x[0]*y[1]+x[1]*y[0]) % 3)
            Z, O = (0, 0), (1, 0)
            F = [(a, b) for a in range(3) for b in range(3)]
            invf = {x: next(y for y in F if mulf(x, y) == O) for x in F if x != Z}
            def normf(v):
                l = next(c for c in v if c != Z); return tuple(mulf(invf[l], c) for c in v)
            def Bf(x, y):
                return addf(addf(mulf(x[0], y[1]), negf(mulf(x[1], y[0]))),
                            addf(mulf(x[2], y[3]), negf(mulf(x[3], y[2]))))
            pts = sorted({normf(v) for v in itertools.product(F, repeat=4) if any(c != Z for c in v)})
            v = len(pts); assert v == 820
            idx = {p: i for i, p in enumerate(pts)}
            perp = []
            for i in range(v):
                m = 0
                for j in range(v):
                    if Bf(pts[i], pts[j]) == Z: m |= 1 << j
                perp.append(m)
            assert all(perp[i].bit_count() == 10*9 + 1 for i in range(v))
            lines = set()
            for i in range(v):
                m = perp[i] & ~(1 << i)
                while m:
                    j = (m & -m).bit_length() - 1
                    L = perp[i] & perp[j]; lines.add(L); m &= ~L
            lines = sorted(lines); assert len(lines) == 820 and all(L.bit_count() == 10 for L in lines)
            X = [perp[i] & ~(1 << i) for i in range(v)]
            qq = 9
        else:
            pts, perp, lines, X = build(q)
            v = len(pts); qq = q
        rN = rank2(lines); rA = rank2(X)
        fN = (qq**3 + 2*qq*qq + qq + 2)//2
        fA = (qq**3 + qq + 2)//2
        okR = (rA == v - rN + 1)
        msg = (f"q={qq}: v={v}; rank2(N)={rN} (formula {fN}); rank2(A)={rA} (formula {fA}); "
               f"(R) holds: {okR}; {round(time.time()-t0,1)} s")
        print(msg, flush=True)
        assert rN == fN and rA == fA and okR
        if qq == 3:
            # exhaustive enumeration of S = span{X_P} (2^16 elements): Example 2.13
            bas = independent_basis(X)
            assert len(bas) == 16
            table_even, table_odd = {}, {}
            # enumerate Gray code / binary
            elems = [0]
            for b in bas:
                elems += [x ^ b for x in elems]
            assert len(elems) == 65536
            lineslist = lines
            def parity(x):
                s = set()
                for L in lineslist:
                    s.add((x & L).bit_count() & 1)
                    if len(s) > 1: return None
                return s.pop()
            for x in elems:
                p = parity(x)
                assert p is not None
                sz = x.bit_count()
                assert sz % 4 == (0 if p == 0 else (qq+1) % 4)
                D = table_even if p == 0 else table_odd
                D[sz] = D.get(sz, 0) + 1
            print("  q=3 exhaustive S: eps=0", dict(sorted(table_even.items())))
            print("  q=3 exhaustive S: eps=1", dict(sorted(table_odd.items())))
            assert table_even == {0:1, 8:45, 12:720, 16:6930, 20:17376, 24:6930, 28:720, 32:45, 40:1}
            assert table_odd == {12:400, 16:8640, 20:14688, 24:8640, 28:400}
        if qq in (5, 7, 11, 13, 9):
            bas = independent_basis(X)
            nz = 20000 if qq <= 7 else 4000
            mods_odd, mods_even = {}, {}
            samples = []
            for _ in range(nz):
                x = 0
                take = random.getrandbits(len(bas))
                for k, b in enumerate(bas):
                    if (take >> k) & 1: x ^= b
                sz = x.bit_count()
                # line parity: use one line for speed? need same parity on all: check the first 100 lines
                par = None; okpar = True
                for L in lines[:min(len(lines), 200)]:
                    pp = (x & L).bit_count() & 1
                    if par is None: par = pp
                    elif par != pp: okpar = False; break
                assert okpar
                assert sz % 4 == (0 if par == 0 else (qq+1) % 4)
                D = mods_odd if par == 1 else mods_even
                D[sz % 4] = D.get(sz % 4, 0) + 1
                if len(samples) < 600: samples.append(x)
            cnt = 0
            for a in range(len(samples)):
                for b in range(a+1, min(len(samples), 120)):
                    assert (samples[a] & samples[b]).bit_count() % 2 == 0
                    cnt += 1
            print(f"  q={qq}: {nz} random S-elements: odd-size mod4 {dict(sorted(mods_odd.items()))}, "
                  f"even-size mod4 {dict(sorted(mods_even.items()))}; {cnt} pairwise intersections all even")
if __name__ == "__main__":
    args = sys.argv[1:]
    primes = [int(a) for a in args] if args else [3, 5, 7, 11, 13, 17, 19]
    main(primes)
