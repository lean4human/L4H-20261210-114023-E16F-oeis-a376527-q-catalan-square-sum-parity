# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s q-Catalan row square-sum parity conjecture (OEIS A376527)

## Original statement

    Let $T(n,j)$ be the entry in row $n$, column $j$ of the Carlitz–Riordan $q$-Catalan triangle (OEIS A227543), with both indices starting at $0$. Thus $T(n,j)=[x^nq^j]F(x,q)$, where $F(x,q)$ is the formal series in $x$ with polynomial coefficients in $q$ determined by
    $$F(x,q)=1+xF(x,q)F(qx,q).$$
    Define
    $$a(n)=\sum_{j=0}^{\binom{n}{2}}T(n,j)^2,$$
    the sequence OEIS A376527. Hanna conjectured that for every $n\in\mathbb Z_{\ge 0}$,
    $$a(n)\text{ is odd}\quad\Longleftrightarrow\quad \exists k\in\mathbb Z_{\ge 0},\ n=2^k-1.$$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A376527. The AUTHOR field dates the entry to October 11, 2024. The conjecture is the third paragraph of COMMENTS.

## Definitions and assumptions

    The sum includes its upper limit $\binom{n}{2}=n(n-1)/2$, with $\binom{0}{2}=0$. The indices $n$ and $k$ are nonnegative integers. Writing $R_n(q)=[x^n]F(x,q)$, the Lean definition uses the coefficient recursion $R_0(q)=1$ and $R_{n+1}(q)=\sum_{i=0}^{n}q^i R_i(q)R_{n-i}(q)$ over $\mathbb Z[q]$.
