# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s conjecture on coefficients congruent to one modulo three in OEIS A338636

## Original statement

    Let $A(x)=\sum_{n\ge0}a(n)x^n$ be the ordinary generating function of OEIS A338636. It is the unique series in $\mathbb{Z}[[x]]$ with $a(0)=1$ satisfying the continued-fraction relation
    $$
    1=A(x)-\cfrac{x}{A(x)-\cfrac{3^2x}{A(x)-\cfrac{5^2x}{A(x)-\cfrac{7^2x}{A(x)-\ddots}}}}.
    $$
    
    Let $b(k)=\mathrm{A191107}(k)$ for $k\ge1$. The sequence $b$ lists in increasing order the smallest set of positive integers containing $1$ and containing both $3m-2$ and $3m+1$ whenever it contains $m$.
    
    Prove that for every positive integer $n$ the following equivalence holds.
    $$
    a(n)\equiv 1\pmod{3}
    \quad\Longleftrightarrow\quad
    \exists\, k\in\mathbb{Z}_{\ge1}\;\; n=b(k).
    $$

## Source or original work

    Paul D. Hanna, OEIS A338636, second item of the Formula section. The Name and Offset sections specify the generating function and the starting index.

## Definitions and assumptions

    For integers $j\ge1$ and $d\ge0$, define the finite tails by
    $$
    T_{j,0}(x)=A(x),\qquad
    T_{j,d+1}(x)=A(x)-(2j+1)^2 x\,T_{j+1,d}(x)^{-1}.
    $$
    Each tail has constant term one, so its inverse exists over the integers. The defining relation means that for every $d\ge0$, the series $1$ and $A(x)-x\,T_{1,d}(x)^{-1}$ agree in every degree from zero through $d+1$.
    
    The increasing enumeration used in the Lean target has the explicit form
    $$
    b(k)=1+3\sum_{j=0}^{k-1}
    \left(\left\lfloor\frac{k-1}{2^j}\right\rfloor\bmod 2\right)3^j
    \qquad(k\ge1).
    $$
    Reading the binary digits of $k-1$ as ternary digits gives the increasing enumeration of the numbers with only zero and one as ternary digits. Multiplying these numbers by three and adding one gives exactly the set specified for $b$.
