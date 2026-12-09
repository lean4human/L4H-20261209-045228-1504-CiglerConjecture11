# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s Conjecture 11 on shifted Hankel determinants of odd Catalan convolution powers

## Original statement

    For every integer $k\ge 1$, every integer $m$ with $0\le m\le k+1$, and every integer $n\ge 0$, prove the identity.
    
    $$
    D_{2k+1,\,m-k+1}\bigl((2k+1)n+k\bigr)
    =(-1)^{kn+\binom{k}{2}}(2k+1)^m(n+1)^m.
    $$

## Source or original work

    Johann Cigler, Some experimental observations about Hankel determinants of convolution powers of Catalan numbers, arXiv:2308.07642v2 (2023), DOI 10.48550/arXiv.2308.07642. Section 2.2, p. 7, Conjecture 11, with definitions (1) and (2) on p. 1.

## Definitions and assumptions

    For a positive integer $r$, let $C_{r,j}$ be the coefficient of degree $j$ in the $r$th power of the Catalan generating function, extended by zero for negative $j$. The coefficients are given by
    
    $$
    C_{r,j}=\begin{cases}
    \dfrac{r}{2j+r}\binom{2j+r}{j}, & j\ge 0,\\
    0, & j<0.
    \end{cases}
    $$
    
    For an integer shift $s$ and a nonnegative integer $N$, define the Hankel determinant by
    
    $$
    D_{r,s}(N)=\det\bigl(C_{r,i+j+s}\bigr)_{0\le i,j<N},
    \qquad D_{r,s}(0)=1.
    $$
    
    The shift $s=m-k+1$ in the conjecture is taken in $\mathbb Z$ and may be negative.
