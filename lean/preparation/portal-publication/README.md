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

## Source attribution

Authors: Paul Erdős

Location: Erdős, Discrete Mathematics, 1988, section 4, page 83. The constructive lower bound prize paragraph immediately after Frankl’s bound. Erdős Problems number 78.

Erdős proved a probabilistic exponential bound in 1947. Gil Cohen and Xin Li gave explicit constructions with larger homogeneous-set thresholds. Formal Conjectures stated the weakly explicit logarithmic target in Lean.

Previous manuscript commit: `837d6e3143b04b152f68849a2693747236e2b68a`

## 中文题名

埃尔德什关于对角拉姆齐数显式指数下界的问题

## 中文题面

设 $R(k,k)$ 是最小的 $N$，使得完全图 $K_N$ 的每种红蓝染边都含有单色的 $K_k$。是否存在常数 $C>1$，使得每个充分大的整数 $k$ 都能通过显式构造得到下界 $R(k,k)>C^k$？

用图表述，是否存在常数 $c>0$ 和一个统一的确定性多项式时间邻接算法，使得对每个充分大的整数 $n$，算法给出的 $n$ 顶点无向简单图 $G_n$ 既没有大小至少为 $\lceil c\log n\rceil$ 的团，也没有这么大的独立集？以 $G_n$ 的边和非边分别代表两种颜色。

## 中文假设

顶点编号从 $0$ 到 $n-1$。算法接收一元编码的 $n$ 和二进制编号 $u,v$，因此对合法的顶点查询，运行时间按 $n$ 的多项式衡量。两个不同顶点相邻，当且仅当算法对至少一种输入顺序返回真。对数为自然对数。

## 中文来源说明

保罗·埃尔德什，《组合分析与图论中的问题和结果》，Discrete Mathematics，1988 年，第 4 节，第 83 页。Erdős Problems 第 78 题。

## Mathematical value

A proof or refutation would determine whether a single algorithm polynomial in the number of vertices can construct graph families with logarithmic homogeneous-set bounds.

## 中文价值说明

证明或否证该命题可判定，是否存在一个按顶点数计为多项式时间的统一算法，构造团和独立集大小都至多为对数级的图族。
