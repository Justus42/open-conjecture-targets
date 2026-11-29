// Program 2 (independent) for the positive control of the closing formula
// L(t, q) for CAN(t, t+2, q). Exact rational arithmetic only (math/big).
//
// Spec: k = t+2, b = 1 + k(q-1), C = (t+2)(t+1)/2,
//
//	c = min(1/2, (t+1)/q, C/b),
//	L = q^t + min{ x >= 0 integer : c*(b*(q^t+x) - q^k) <= C*x*(x+1)/2 }.
//
// Usage: go run . <dir with ca_frame.csv, lower_bounds.csv, lower_bound_seeds.csv> <out.csv>
package main

import (
	"encoding/csv"
	"fmt"
	"math/big"
	"os"
	"path/filepath"
	"sort"
	"strconv"
)

type variant int

const (
	formulaTrue  variant = iota
	falseCOne            // negative control 1: c := 1 (drops the factor 1/2)
	falseNoQk            // negative control 2: q^k replaced by 0
	falseRHSHalf         // negative control 3: right side without factor C
)

func ipow(a, e int64) *big.Int { return new(big.Int).Exp(big.NewInt(a), big.NewInt(e), nil) }

func rat(a *big.Int) *big.Rat { return new(big.Rat).SetInt(a) }

func minRat(xs ...*big.Rat) *big.Rat {
	m := xs[0]
	for _, x := range xs[1:] {
		if x.Cmp(m) < 0 {
			m = x
		}
	}
	return m
}

type params struct {
	t, q, k int64
	b, C    *big.Int
	c       *big.Rat
	qt, qk  *big.Int
	v       variant
}

func mkParams(t, q int64, v variant) params {
	k := t + 2
	b := big.NewInt(1 + k*(q-1))
	C := big.NewInt((t + 2) * (t + 1) / 2)
	c := minRat(big.NewRat(1, 2), big.NewRat(t+1, q), new(big.Rat).SetFrac(C, b))
	qk := ipow(q, k)
	if v == falseCOne {
		c = big.NewRat(1, 1)
	}
	if v == falseNoQk {
		qk = big.NewInt(0)
	}
	return params{t, q, k, b, C, c, ipow(q, t), qk, v}
}

// holds reports whether c*(b*(q^t+x) - q^k) <= C*x*(x+1)/2, exactly.
func (p params) holds(x *big.Int) bool {
	n := new(big.Int).Add(p.qt, x)
	lhs := new(big.Int).Mul(p.b, n)
	lhs.Sub(lhs, p.qk)
	l := new(big.Rat).Mul(p.c, rat(lhs))
	r := new(big.Int).Add(x, big.NewInt(1))
	r.Mul(r, x)
	if p.v != falseRHSHalf {
		r.Mul(r, p.C)
	}
	rr := new(big.Rat).SetFrac(r, big.NewInt(2))
	return l.Cmp(rr) <= 0
}

// minX returns the least x >= 0 with holds(x).
// If holds(0): 0. Otherwise f(x) = RHS - LHS is a convex quadratic in x with
// f(0) < 0, so {x >= 0 : f(x) >= 0} is [r, inf); a doubling search then a
// bisection find it. Minimality is re-checked by the caller: holds(x) and
// !holds(x-1) plus f(0) < 0 and convexity exclude every smaller x.
func (p params) minX() *big.Int {
	zero := big.NewInt(0)
	if p.holds(zero) {
		return zero
	}
	hi := big.NewInt(1)
	for !p.holds(hi) {
		hi.Lsh(hi, 1)
	}
	lo := new(big.Int).Rsh(hi, 1) // !holds(lo) (lo = 0 or a failed doubling step)
	one := big.NewInt(1)
	for new(big.Int).Sub(hi, lo).Cmp(one) > 0 {
		mid := new(big.Int).Add(lo, hi)
		mid.Rsh(mid, 1)
		if p.holds(mid) {
			hi = mid
		} else {
			lo = mid
		}
	}
	return hi
}

func L(t, q int64, v variant) (*big.Int, *big.Int) {
	p := mkParams(t, q, v)
	x := p.minX()
	if x.Sign() > 0 {
		xm := new(big.Int).Sub(x, big.NewInt(1))
		if !p.holds(x) || p.holds(xm) || p.holds(big.NewInt(0)) {
			panic(fmt.Sprintf("minimality check failed at t=%d q=%d", t, q))
		}
	}
	// brute-force cross check where cheap
	if x.IsInt64() && x.Int64() <= 200000 {
		for y := int64(0); y < x.Int64(); y++ {
			if p.holds(big.NewInt(y)) {
				panic(fmt.Sprintf("brute force found smaller x=%d at t=%d q=%d", y, t, q))
			}
		}
	}
	return new(big.Int).Add(p.qt, x), x
}

// ---------- reference data from ca-tools ----------

type key struct{ t, v, k int64 }

type ref struct {
	upper    *big.Int // best known N: min N over frame rows with same t, v and k' >= k
	upperSrc string
	lower    *big.Int // best known lower bound (lower_bounds.csv, seeds, frame lb at k)
	lowerSrc string
	exact    bool // lower == upper, or a seed with exact = 1
	exactVal *big.Int
}

func readCSV(path string) ([]map[string]string, error) {
	f, err := os.Open(path)
	if err != nil {
		return nil, err
	}
	defer f.Close()
	r := csv.NewReader(f)
	r.FieldsPerRecord = -1
	all, err := r.ReadAll()
	if err != nil {
		return nil, err
	}
	var out []map[string]string
	for _, row := range all[1:] {
		m := map[string]string{}
		for i, h := range all[0] {
			if i < len(row) {
				m[h] = row[i]
			}
		}
		out = append(out, m)
	}
	return out, nil
}

func atoi(s string) int64 {
	n, err := strconv.ParseInt(s, 10, 64)
	if err != nil {
		panic(fmt.Sprintf("bad integer %q", s))
	}
	return n
}

func bigOf(s string) *big.Int {
	n, ok := new(big.Int).SetString(s, 10)
	if !ok {
		panic(fmt.Sprintf("bad integer %q", s))
	}
	return n
}

type refs struct {
	frame []map[string]string
	lbs   []map[string]string
	seeds []map[string]string
}

func (R refs) lookup(t, v, k int64) ref {
	var out ref
	for _, r := range R.frame {
		if atoi(r["t"]) != t || atoi(r["v"]) != v || atoi(r["k"]) < k {
			continue
		}
		n := bigOf(r["N"])
		if out.upper == nil || n.Cmp(out.upper) < 0 {
			out.upper = n
			out.upperSrc = fmt.Sprintf("ca_frame k=%s id=%s", r["k"], r["id"])
		}
		if atoi(r["k"]) == k && r["lb"] != "" {
			lb := bigOf(r["lb"])
			if out.lower == nil || lb.Cmp(out.lower) > 0 {
				out.lower, out.lowerSrc = lb, "ca_frame lb "+r["lb_rule"]
			}
		}
	}
	for _, r := range R.lbs {
		if atoi(r["t"]) != t || atoi(r["v"]) != v || atoi(r["k_min"]) > k || atoi(r["k_max"]) < k {
			continue
		}
		lb := bigOf(r["bound"])
		if out.lower == nil || lb.Cmp(out.lower) > 0 {
			out.lower, out.lowerSrc = lb, "lower_bounds "+r["rule"]
		}
	}
	for _, r := range R.seeds {
		if atoi(r["t"]) != t || atoi(r["v"]) != v || atoi(r["k"]) != k {
			continue
		}
		lb := bigOf(r["bound"])
		if out.lower == nil || lb.Cmp(out.lower) >= 0 {
			out.lower, out.lowerSrc = lb, "seed"
		}
		if r["exact"] == "1" {
			out.exact, out.exactVal = true, lb
		}
	}
	if !out.exact && out.lower != nil && out.upper != nil && out.lower.Cmp(out.upper) == 0 {
		out.exact, out.exactVal = true, out.upper
	}
	return out
}

type cell struct {
	t, q int64
	tag  string
}

func cells() []cell {
	seen := map[[2]int64]int{}
	var cs []cell
	add := func(t, q int64, tag string) {
		kk := [2]int64{t, q}
		if i, ok := seen[kk]; ok {
			cs[i].tag += "+" + tag
			return
		}
		seen[kk] = len(cs)
		cs = append(cs, cell{t, q, tag})
	}
	for q := int64(2); q <= 9; q++ {
		for t := q; t <= 10; t++ {
			add(t, q, "grid")
		}
	}
	add(2, 2, "named")
	add(3, 2, "named")
	add(3, 3, "named")
	add(2, 3, "named")
	for n := int64(4); n <= 40; n++ {
		add(n-2, 2, "binary")
	}
	sort.SliceStable(cs, func(i, j int) bool {
		if cs[i].q != cs[j].q {
			return cs[i].q < cs[j].q
		}
		return cs[i].t < cs[j].t
	})
	return cs
}

func je(n int64) *big.Int { return new(big.Int).Div(ipow(2, n), big.NewInt(3)) }

type verdict struct {
	cell      cell
	L, x      *big.Int
	cmpVal    *big.Int
	cmpKind   string
	violation bool
	r         ref
}

func evaluate(R refs, v variant) []verdict {
	var out []verdict
	for _, c := range cells() {
		Lv, x := L(c.t, c.q, v)
		r := R.lookup(c.t, c.q, c.t+2)
		vd := verdict{cell: c, L: Lv, x: x, r: r}
		// reference value: true value if known, else best known upper bound
		switch {
		case r.exact:
			vd.cmpVal, vd.cmpKind = r.exactVal, "exact"
		case c.q == 2 && r.upper == nil:
			vd.cmpVal, vd.cmpKind = je(c.t+2), "JE floor(2^n/3)"
		case r.upper != nil:
			vd.cmpVal, vd.cmpKind = r.upper, "upper"
		default:
			vd.cmpKind = "none"
		}
		if c.q == 2 {
			// binary cells: Johnson-Entringer value must agree with ca-tools where both exist
			j := je(c.t + 2)
			if r.upper != nil && r.upper.Cmp(j) < 0 {
				fmt.Fprintf(os.Stderr, "WARNING: ca-tools upper %v below JE %v at t=%d\n", r.upper, j, c.t)
			}
			if vd.cmpKind == "upper" && r.upper.Cmp(j) > 0 {
				vd.cmpVal, vd.cmpKind = j, "JE floor(2^n/3)"
			}
		}
		if vd.cmpVal != nil && Lv.Cmp(vd.cmpVal) > 0 {
			vd.violation = true
		}
		out = append(out, vd)
	}
	return out
}

func s(b *big.Int) string {
	if b == nil {
		return ""
	}
	return b.String()
}

func main() {
	if len(os.Args) != 3 {
		fmt.Fprintln(os.Stderr, "usage: r2p2 <ca-tools table dir> <out.csv>")
		os.Exit(2)
	}
	dir := os.Args[1]
	fr, err1 := readCSV(filepath.Join(dir, "ca_frame.csv"))
	lb, err2 := readCSV(filepath.Join(dir, "lower_bounds.csv"))
	sd, err3 := readCSV(filepath.Join(dir, "lower_bound_seeds.csv"))
	for _, e := range []error{err1, err2, err3} {
		if e != nil {
			panic(e)
		}
	}
	R := refs{fr, lb, sd}

	// Positive control of the tool itself (values from ZIEL.md, hand-checked
	// there or in the report): (2,2)->5, (3,2)->10, (4,4)->264, (5,5)->3150.
	for _, pc := range []struct{ t, q, want int64 }{{2, 2, 5}, {3, 2, 10}, {4, 4, 264}, {5, 5, 3150}} {
		got, _ := L(pc.t, pc.q, formulaTrue)
		if got.Cmp(big.NewInt(pc.want)) != 0 {
			fmt.Printf("POSITIVE CONTROL FAILED: L(%d,%d)=%v want %d\n", pc.t, pc.q, got, pc.want)
			os.Exit(1)
		}
	}
	fmt.Println("positive control of the tool: ok (L(2,2)=5, L(3,2)=10, L(4,4)=264, L(5,5)=3150)")

	res := evaluate(R, formulaTrue)
	f, err := os.Create(os.Args[2])
	if err != nil {
		panic(err)
	}
	w := csv.NewWriter(f)
	w.Write([]string{"t", "k", "q", "tag", "x", "L", "ref_kind", "ref_value", "violation", "ca_upper", "ca_upper_src", "ca_lower", "ca_lower_src", "L_minus_ca_lower"})
	nv, nnone, nexact, nabove := 0, 0, 0, 0
	for _, v := range res {
		d := ""
		if v.r.lower != nil {
			d = new(big.Int).Sub(v.L, v.r.lower).String()
			if v.L.Cmp(v.r.lower) > 0 {
				nabove++
			}
		}
		w.Write([]string{fmt.Sprint(v.cell.t), fmt.Sprint(v.cell.t + 2), fmt.Sprint(v.cell.q), v.cell.tag, s(v.x), s(v.L),
			v.cmpKind, s(v.cmpVal), strconv.FormatBool(v.violation), s(v.r.upper), v.r.upperSrc, s(v.r.lower), v.r.lowerSrc, d})
		if v.violation {
			nv++
			fmt.Printf("VIOLATION: (t,k,q)=(%d,%d,%d) L=%v > %s %v\n", v.cell.t, v.cell.t+2, v.cell.q, v.L, v.cmpKind, v.cmpVal)
		}
		if v.cmpKind == "none" {
			nnone++
			fmt.Printf("NO REFERENCE: (t,k,q)=(%d,%d,%d) L=%v\n", v.cell.t, v.cell.t+2, v.cell.q, v.L)
		}
		if v.cmpKind == "exact" && v.L.Cmp(v.cmpVal) == 0 {
			nexact++
		}
	}
	w.Flush()
	f.Close()
	fmt.Printf("cells=%d violations=%d no_reference=%d L_equals_exact=%d L_above_ca_lower=%d\n", len(res), nv, nnone, nexact, nabove)

	// Negative controls: each corrupted formula must produce >= 1 violation.
	negOK := true
	for _, nc := range []struct {
		v    variant
		name string
	}{{falseCOne, "c:=1"}, {falseNoQk, "q^k:=0"}, {falseRHSHalf, "RHS without C"}} {
		cnt := 0
		var first string
		for _, v := range evaluate(R, nc.v) {
			if v.violation {
				if cnt == 0 {
					first = fmt.Sprintf("(t,k,q)=(%d,%d,%d) L=%v > %v", v.cell.t, v.cell.t+2, v.cell.q, v.L, v.cmpVal)
				}
				cnt++
			}
		}
		fmt.Printf("negative control %-14s violations=%d first: %s\n", nc.name, cnt, first)
		if cnt == 0 {
			negOK = false
		}
	}
	// Negative control of the comparison: a fake exact seed one below L at
	// (4,6,4) must be reported as a violation.
	fakeSeeds := append([]map[string]string{{"t": "4", "v": "4", "k": "6", "bound": "263", "exact": "1"}}, R.seeds...)
	fakeHit := false
	for _, v := range evaluate(refs{R.frame, R.lbs, fakeSeeds}, formulaTrue) {
		if v.cell.t == 4 && v.cell.q == 4 && v.violation {
			fakeHit = true
		}
	}
	fmt.Printf("negative control fake reference 263 at (4,6,4): fired=%v\n", fakeHit)
	if !fakeHit {
		negOK = false
	}
	if !negOK {
		fmt.Println("NEGATIVE CONTROL FAILED")
		os.Exit(1)
	}
	fmt.Println("negative controls: all fired")
	if nv > 0 {
		os.Exit(3)
	}
}
