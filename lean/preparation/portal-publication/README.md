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

## Source attribution

Authors: Bilal Ahmad Rather

Location: arXiv:2606.04789v2, Section 3, Remark 3.6, p. 13, first question extending Theorem 3.3, pp. 10–11.

Bilal Ahmad Rather posed the annular extension in Remark 3.6. At Trureturing commit f756fd7a6fd9869b09ad875b9114a42b6a8d663d the declaration RatherAnnulus.independence_roots_annulus states both strict bounds for every nonexceptional complex root on the full native zero-divisor graph, for every ordered pair of primes and every exponent at least three. The proof applies the inner and outer nonvanishing estimates to the same shifted root and excludes both boundary circles. The separate coefficient log-concavity question in Remark 3.6 has its own scope and remains open in the supplied source note. The transfer to the precise publication target awaits verification.

Previous manuscript commit: `1fd593a92b93af94ce7f4b5a1bb1b3fd64cb2db1`

## 中文题名

Rather 的环域根界能否推广到模数为素数幂与另一素数之积的零因子图？

## 中文题面

对于任意素数 $p<q$ 及任意整数 $h\ge 3$，令 $G=\Gamma(\mathbb{Z}/(p^h q)\mathbb{Z})$，并记其独立多项式为 $I(G,X)$。$I(G,X)$ 的每个满足 $x\ne -1$ 的复根 $x$ 是否都满足以下严格的环域界？

$$
\frac{1}{2}<|1+x|<2.
$$

## 中文假设

令 $R=\mathbb{Z}/(p^h q)\mathbb{Z}$。图 $G=\Gamma(R)$ 的顶点是所有满足下述条件的非零剩余类 $u\in R$：存在非零的 $v\in R$ 使得 $uv=0$。两个不同顶点相邻当且仅当它们的乘积为零。独立集是全体顶点的子集，其中任意两个不同顶点均不相邻。独立多项式计数所有独立集，包括空集：
$$
I(G,X)=\sum_{\substack{S\subseteq V(G)\\S\text{ 为独立集}}}X^{|S|}
=\sum_{k=0}^{\alpha(G)}s_k(G)X^k,
$$
其中 $s_k(G)$ 为大小为 $k$ 的独立集数目，$\alpha(G)$ 为图的独立数。根在 $\mathbb{C}$ 中取值，唯一排除的是 $x=-1$。对上述所有素数及指数，两个不等式均为严格不等式。

## 中文来源说明

Bilal Ahmad Rather，《Combinatorial and analytic aspects of independence polynomials of zero divisor graphs》（零因子图独立多项式的组合与分析性质），arXiv:2606.04789v2（2026 年 12 月 9 日）。 第 3 节，注记 3.6，第 13 页，第一个问题（推广第 10–11 页的定理 3.3）。图与多项式的定义见第 1–2 节，第 2–3 页。
