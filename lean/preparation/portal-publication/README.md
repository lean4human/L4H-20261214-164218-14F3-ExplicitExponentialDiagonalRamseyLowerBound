# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős’s problem on explicit exponential lower bounds for diagonal Ramsey numbers

## Original statement

    Let $R(k,k)$ be the least $N$ such that every red-blue colouring of the edges of the complete graph $K_N$ contains a monochromatic $K_k$. Can one obtain an explicit exponential lower bound $R(k,k)>C^k$ for some constant $C>1$ and every sufficiently large integer $k$?
    
    In the graph formulation, is there a constant $c>0$ and a single deterministic polynomial-time adjacency algorithm that, for every sufficiently large integer $n$, describes a simple undirected graph $G_n$ on $n$ vertices with no clique or independent set of size at least $\lceil c\log n\rceil$? Edges and nonedges of $G_n$ give the two colours.

## Source or original work

    Paul Erdős, Problems and results in combinatorial analysis and graph theory, Discrete Mathematics, 1988, section 4, page 83. Erdős Problems, number 78.

## Definitions and assumptions

    The vertices are labelled from $0$ to $n-1$. The algorithm receives $n$ in unary and the vertex labels $u,v$ in binary, so polynomial time here is measured in $n$ for valid vertex queries. Distinct vertices are adjacent when the Boolean algorithm returns true for either ordering of their labels. The logarithm is natural.
