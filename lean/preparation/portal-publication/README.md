# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Equality in the non-bent component bound for quadratic maps

## Original statement

    Let $n$ and $m$ be dimensions with $n$ even and $n\le 2m-6$. Does there exist a quadratic map $F\colon\mathbb F_2^n\to\mathbb F_2^m$ for which the number of nontrivial non-bent components is exactly
    $$
    2^{m-n/2}+2^{m-n/2-2}+2^{m-n/2-3}-1\,?
    $$
    The Lean target expresses the negative answer for every admissible pair of dimensions.

## Source or original work

    Sophie Hannah Bénéteau, Nicolas Goluboff, Lukas Kölsch, and Divyesh Vaghasiya, On the Walsh spectra of quadratic APN functions. arXiv version three dated May 17, 2026. Open Problem Four in Section Six on page fourteen.

## Definitions and assumptions

    A map is quadratic when each coordinate has Boolean degree at most two, so affine terms are allowed. For each $b\in\mathbb F_2^m$, write $F_b(x)=\langle b,F(x)\rangle$, with the usual binary dot product. Define
    $$
    W_F(b,a)=\sum_{x\in\mathbb F_2^n}(-1)^{F_b(x)+\langle x,a\rangle}
    \qquad(a\in\mathbb F_2^n).
    $$
    The component indexed by $b$ is bent when $|W_F(b,a)|=2^{n/2}$ for every $a$. Count the indices $b\ne 0$ for which this equality fails for at least one $a$.
