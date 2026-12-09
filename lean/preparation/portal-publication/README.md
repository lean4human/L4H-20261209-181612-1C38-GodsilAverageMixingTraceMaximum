# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum adjacency average mixing trace on connected graphs (Godsil–Guo–Sobchuk Conjecture 9.1)

## Original statement

    Let $G$ be a connected finite simple graph on $n$ vertices, and let $K_n$ be the complete graph on $n$ vertices. For each distinct eigenvalue $\theta$ of the adjacency matrix $A(G)$, let $E_\theta(G)$ be the orthogonal projection onto its eigenspace. The average mixing matrix for the continuous-time quantum walk with adjacency Hamiltonian is
    
    $$
    \widehat M_A(G)=\sum_{\theta\in\operatorname{Spec}(A(G))} E_\theta(G)\circ E_\theta(G),
    $$
    
    where $\circ$ denotes entrywise multiplication. Show that for every such $G$,
    
    $$
    \operatorname{tr}\widehat M_A(G)\le \operatorname{tr}\widehat M_A(K_n).
    $$

## Source or original work

    Chris Godsil, Krystal Guo and Mariia Sobchuk, Diagonal entries of the average mixing matrix, arXiv:1910.02039v1 (2019). §9, Conjecture 9.1, printed and PDF p. 15. The lead-in citing Table 2 and Corollary 6.3 is on p. 13.

## Definitions and assumptions

    The graph is undirected, has no loops or multiple edges, and is connected, so $n\ge 1$. The archive for Conjecture 9.1 specifies the connected-graph reading. For $n\ge 2$, the edgeless graph has average mixing matrix $I_n$ and trace $n$, which exceeds the complete graph trace $n-2+2/n$.
