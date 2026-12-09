# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nonunivalence radius conjecture for complex polynomials (Conjecture 4)

## Original statement

    Let $F\in\mathbb C[z]$ have degree $n\ge 1$ and satisfy $F(0)=0$. For each finite real $p\ge1$, let $z_1,\ldots,z_n$ be the zeros of $F$ counted with multiplicity and set
    $$
    \sigma_p(F)=\min_{c\in\mathbb C}\left(\frac1n\sum_{j=1}^n|z_j-c|^p\right)^{1/p}.
    $$
    Is it true that for every such polynomial and every such $p$, whenever $r>\sigma_p(F)\sin(\pi/n)$, the restriction of $F$ to the closed disk $\{z\in\mathbb C:|z|\le r\}$ fails to be injective?

## Source or original work

    Dmitry Khavinson, Rajesh Pereira, Mihai Putinar, Edward B. Saff, and Serguei Shimorin, Borcea’s variance conjectures on the critical points of polynomials, arXiv:1010.5167v2 (10 January 2011), DOI 10.1007/978-3-0348-0142-3_16. §5, Conjecture 4, p. 10 (PDF p. 10), following Theorem 5.1 (Alexander–Kakeya).

## Definitions and assumptions

    The degree $n$ is a positive integer. The polynomial has complex coefficients and vanishes at the origin. The real parameter $p$ is finite and at least $1$. All zeros are counted with algebraic multiplicity and the minimum ranges over all complex centers. The radius exceeds the stated bound strictly.
