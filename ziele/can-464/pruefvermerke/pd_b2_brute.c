/* Exhaustive search: does a CA(N; t, k, 2) exist? Rows distinct (repeats never help for existence).
   Usage: pd_b2_brute t k N   -> prints count of N-subsets of {0,1}^k that are covering arrays. */
#include <stdio.h>
#include <stdlib.h>
static int t,k,N,W,nT; static int Tm[64][8];
static unsigned long long cover[64]; /* bitmask of covered t-tuples per T, stack-copied */
static long long found=0, visited=0;
static int ttuple(int w,int ti){int v=0;for(int i=0;i<t;i++)v=(v<<1)|((w>>Tm[ti][i])&1);return v;}
static int tup[256][64];
static void rec(int start,int depth,unsigned long long *cov){
  visited++;
  if(depth==N){for(int ti=0;ti<nT;ti++) if(cov[ti]!=(1ULL<<(1<<t))-1ULL && !( (1<<t)==64 && cov[ti]==~0ULL)) return; found++; return;}
  /* prune: each T needs uncovered count <= remaining rows */
  int rem=N-depth;
  for(int ti=0;ti<nT;ti++){int unc=(1<<t)-__builtin_popcountll(cov[ti]); if(unc>rem) return;}
  unsigned long long nc[64];
  for(int w=start;w<W;w++){ for(int ti=0;ti<nT;ti++) nc[ti]=cov[ti]|(1ULL<<tup[w][ti]); rec(w+1,depth+1,nc);} }
int main(int c,char**v){t=atoi(v[1]);k=atoi(v[2]);N=atoi(v[3]);W=1<<k;nT=0;
  for(int m=0;m<(1<<k);m++) if(__builtin_popcount(m)==t){int j=0;for(int i=0;i<k;i++) if(m>>i&1) Tm[nT][j++]=i; nT++;}
  for(int w=0;w<W;w++) for(int ti=0;ti<nT;ti++) tup[w][ti]=ttuple(w,ti);
  unsigned long long cov[64]={0}; rec(0,0,cov);
  printf("t=%d k=%d N=%d: CA count=%lld (nodes %lld)\n",t,k,N,found,visited); return 0;}
