# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does Rather’s annular root bound extend to zero-divisor graphs for a prime power times a prime?

## Original statement

    For every pair of primes $p<q$ and every integer $h\ge 3$, let $G=\Gamma(\mathbb{Z}/(p^h q)\mathbb{Z})$ and let $I(G,X)$ be its independence polynomial. Does every complex root $x\ne -1$ of $I(G,X)$ satisfy the following strict annular bound?
    
    $$
    \frac{1}{2}<|1+x|<2.
    $$

## Source or original work

    Bilal Ahmad Rather, Combinatorial and analytic aspects of independence polynomials of zero divisor graphs, arXiv:2606.04789v2 (9 December 2026). Section 3, Remark 3.6, p. 13, first question (extension of Theorem 3.3, pp. 10–11). Graph and polynomial definitions in Sections 1–2, pp. 2–3.

## Definitions and assumptions

    Put $R=\mathbb{Z}/(p^h q)\mathbb{Z}$. The vertex set of $G=\Gamma(R)$ consists of the nonzero residues $u\in R$ such that there is a nonzero $v\in R$ with $uv=0$. Two distinct vertices are adjacent exactly when their product is zero. An independent set is a subset of the full vertex set containing no adjacent pair. The independence polynomial counts all independent sets, including the empty set:
    $$
    I(G,X)=\sum_{\substack{S\subseteq V(G)\\S\text{ independent}}}X^{|S|}
    =\sum_{k=0}^{\alpha(G)}s_k(G)X^k,
    $$
    where $s_k(G)$ counts independent sets of size $k$ and $\alpha(G)$ is the independence number. Roots are taken over $\mathbb{C}$, with the single exception $x=-1$. Both inequalities are strict, for all the indicated primes and exponents.
