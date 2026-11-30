/* Rechnertest B3, part (b): q = 3, n = 4. Exhaustive over all sets U of M = 3 + e distinct words in Z_3^4
   with strength 1 (every column shows all 3 symbols) that contain the word 0000. Every strength-1 set is a
   translate of such a set, and all quantities below are translation invariant.
   For each U every link of B3 is tested with q = 3 (m = 1, all coefficients integral):
   I6 pointwise, I7: H2 <= |V| - S1 + S2, I8, I9, I10, I11 (equality and Q3 bound), I12 (equality and Q2 bound),
   I14: H2 <= -15e + 6Q2 + 15P1 + 11P2 + 6P3, I13: H2 <= F(e) = 15e^2 - 6e.
   Usage: ./teil_b_q3 EMAX            (EMAX <= 4)
          ./teil_b_q3 EMAX neg        negative control: tests the false bound H2 <= F(e) - 1 (must fail)   */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define W 81
#define N 4
static int dig[W][N], dist[W][W];
static int sel[8], M, e, neg;
static int cnt1[W], cnt2[W];          /* #u in U with dist<=1, dist==2 */
static long long nsets, viol[16], tight, maxH2;
static double maxratio;
static const char *names[] = {"I6", "I7", "I8", "I9", "I10", "I11eq", "I11Q3", "I12eq", "I12Q2", "I14", "I13F"};
static long long C2(long long a) { return a * (a - 1) / 2; }

static void leaf(void) {
  /* strength 1 */
  for (int c = 0; c < N; c++) {
    int seen = 0;
    for (int i = 0; i < M; i++) seen |= 1 << dig[sel[i]][c];
    if (seen != 7) return;
  }
  nsets++;
  long long V = 0, S1 = 0, S2 = 0, H2 = 0; int bad6 = 0;
  for (int w = 0; w < W; w++) {
    if (cnt1[w]) continue;
    V++; S1 += cnt2[w]; S2 += C2(cnt2[w]);
    if (cnt2[w] == 0) H2++;
    long long d = cnt2[w]; long long poly = 1 - d + C2(d);   /* m = 1 */
    if ((d == 0 ? 1 : 0) > poly) bad6 = 1;
  }
  long long P[N + 1] = {0};
  for (int i = 0; i < M; i++) for (int j = i + 1; j < M; j++) P[dist[sel[i]][sel[j]]]++;
  long long Q3 = 0;
  for (int c = 0; c < N; c++) { int m[3] = {0}; for (int i = 0; i < M; i++) m[dig[sel[i]][c]]++;
    for (int a = 0; a < 3; a++) Q3 += C2(m[a] - 1); }
  long long Q2 = C2(M - 3);          /* A = empty set, single fibre of size M = q + r */
  long long b8 = 81 * 2 - 9LL * e + 3 * P[1] + 2 * P[2];
  long long b9 = 6LL * 4 * (3 + e) - 12 * P[1] - 6 * P[2] - 6 * P[3];
  long long b10 = 6 * P[1] + 9 * P[2] + 6 * P[3] + 6 * P[4];
  long long l11 = 3 * P[1] + 2 * P[2] + P[3], r11 = 4LL * e + Q3;
  long long l12 = 1 * P[1] + 1 * P[2] + 1 * P[3] + P[4], r12 = 1LL * (1 * 3 + 3LL * e) + Q2;
  long long i14 = -15LL * e + 6 * Q2 + 15 * P[1] + 11 * P[2] + 6 * P[3];
  long long F = 15LL * e * e - 6LL * e - (neg ? 1 : 0);
  int ok[11] = {!bad6, H2 <= V - S1 + S2, V <= b8, S1 >= b9, S2 <= b10, l11 == r11, Q3 <= 4 * C2(e),
                l12 == r12, Q2 <= 1 * C2(e), H2 <= i14, H2 <= F};
  for (int k = 0; k < 11; k++) if (!ok[k]) { if (viol[k] < 3) { fprintf(stderr, "violation %s e=%d U=", names[k], e);
        for (int i = 0; i < M; i++) fprintf(stderr, "%d%d%d%d ", dig[sel[i]][0], dig[sel[i]][1], dig[sel[i]][2], dig[sel[i]][3]);
        fprintf(stderr, "H2=%lld F=%lld\n", H2, F); } viol[k]++; }
  if (H2 == F) tight++;
  if (H2 > maxH2) maxH2 = H2;
  if (F > 0 && (double)H2 / F > maxratio) maxratio = (double)H2 / F;
}
static void add(int w, int s) { for (int v = 0; v < W; v++) { int d = dist[w][v]; if (d <= 1) cnt1[v] += s; else if (d == 2) cnt2[v] += s; } }
static void rec(int depth, int start) {
  if (depth == M) { leaf(); return; }
  for (int w = start; w <= W - (M - depth); w++) { sel[depth] = w; add(w, 1); rec(depth + 1, w + 1); add(w, -1); }
}
int main(int argc, char **argv) {
  int emax = argc > 1 ? atoi(argv[1]) : 3; neg = argc > 2 && !strcmp(argv[2], "neg");
  for (int w = 0; w < W; w++) { int x = w; for (int c = N - 1; c >= 0; c--) { dig[w][c] = x % 3; x /= 3; } }
  for (int a = 0; a < W; a++) for (int b = 0; b < W; b++) { int d = 0; for (int c = 0; c < N; c++) d += dig[a][c] != dig[b][c]; dist[a][b] = d; }
  for (e = 0; e <= emax; e++) {
    M = 3 + e; nsets = 0; tight = 0; maxH2 = 0; maxratio = 0; memset(viol, 0, sizeof viol);
    sel[0] = 0; add(0, 1); rec(1, 1); add(0, -1);
    printf("e=%d M=%d sets=%lld F(e)=%lld maxH2=%lld tight(H2==F)=%lld max H2/F=%.4f violations:",
           e, M, nsets, 15LL * e * e - 6LL * e - (neg ? 1 : 0), maxH2, tight, maxratio);
    for (int k = 0; k < 11; k++) printf(" %s=%lld", names[k], viol[k]);
    printf("\n"); fflush(stdout);
  }
  return 0;
}
