# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s generating-function conjecture for tetravalent nodes of the kisrhombille tiling

## Original statement

    For each $n\in\mathbb{N}$ including $0$, let $a(n)$ be the number of vertices of the graph $G$ defined below at shortest-path distance exactly $n$ from its chosen tetravalent vertex. Prove the following identity in $\mathbb{Z}[[x]]$.
    
    $$
    \sum_{n=0}^{\infty}a(n)x^n
    =\frac{1+4x+18x^2+16x^3+x^4-4x^5}{(1-x)^2(1+x)^2}
    $$
    
    The denominator equals $(1-x^2)^2$ and has coefficient $1$ in degree zero. The identity is equivalent to the equality obtained by multiplying both sides by $(1-x^2)^2$.

## Source or original work

    N. J. A. Sloane, “Coordination sequence of Dual(4.6.12) tiling with respect to a tetravalent node,” The On-Line Encyclopedia of Integer Sequences, A298040 (2018), rev. 36. Generating-function conjecture by Colin Barker, FORMULA, 1 April 2020.

## Definitions and assumptions

    Take the equilateral triangular lattice with coordinates $(i,j)\in\mathbb{Z}^2$ in a basis of unit lattice vectors at an angle of $60^\circ$. The graph $G$ has one vertex for each lattice vertex, lattice edge and elementary triangular face. Two distinct vertices of $G$ are adjacent exactly when the lattice simplex of one is a face of the simplex of the other. This is the graph of the barycentric subdivision, the kisrhombille tiling dual to the $4.6.12$ tiling. The edge with endpoints $(0,0)$ and $(1,0)$ gives the chosen tetravalent vertex of $G$. Every lattice edge has two endpoints and two incident faces, and lattice symmetries take any edge to any other.
