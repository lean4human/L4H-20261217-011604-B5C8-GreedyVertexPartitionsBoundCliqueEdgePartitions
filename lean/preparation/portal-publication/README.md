# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A clique partition bound from greedy vertex partitions of four-clique-free graphs

## Original statement

    Let $G$ be a four-clique-free simple graph with $n$ vertices and $k$ edges. For every greedy partition of its vertices into $r$ cliques, does $G$ admit an edge partition into $c$ cliques satisfying $$c+2\max\{0,k-r(n-r)\}\le k?$$

## Source or original work

    Győri and Keszegh, Conjecture 2, the edge-disjoint packing inequality. He, Ma, Wang and Zu, On the number of triangles in four-clique-free graphs, final paragraph of Section 4.

## Definitions and assumptions

    A greedy vertex partition has nonempty clique parts. For every integer $\ell\ge0$, the union of parts with at most $\ell$ vertices induces a graph with no clique of size $\ell+1$. Each edge of $G$ belongs to exactly one clique of the edge partition, which uses single edges and triangles.
