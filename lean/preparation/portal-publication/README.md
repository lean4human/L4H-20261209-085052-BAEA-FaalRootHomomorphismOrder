# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Teimoori Faal’s Open Problem 6, first question, on the homomorphism order and largest negative clique roots

## Original statement

    For a marked graph pair $A=(G,B)$, set
    $$C_B(G;x,y)=\sum_{K\subseteq V(G),\ K\text{ a clique}} x^{|K|}y^{|K\cap B|}.$$
    For each real $y\in[0,1]$, let $\zeta_A(y)$ be the greatest negative real zero in $x$ of $C_B(G;x,y)$, with value $-\infty$ when there is no negative real zero.
    
    Can these root values induce a partial order compatible with rooted graph homomorphisms? For the pointwise weak comparison on mutual rooted homomorphism classes, the precise question is whether there exists an antisymmetric relation $R$ such that for every pair of marked graphs $A,A'$, if $\zeta_A(y)\le\zeta_{A'}(y)$ for all $y\in[0,1]$, then $R([A],[A'])$. This is the antisymmetry requirement for a partial order retaining all these comparisons.

## Source or original work

    Hossein Teimoori Faal. A Bivariate B-Restricted Clique Polynomial: From Local Neighborhoods to Global Expansion. arXiv:2602.24151v1 (27 February 2026). Section 7, Open Problems, item 6, first question (p. 18). The polynomial and its largest negative root are defined in Definition 2.1 and §2.3 (p. 4).

## Definitions and assumptions

    Each pair consists of a finite simple undirected graph $G$ and an arbitrary marked subset $B\subseteq V(G)$. A rooted homomorphism $(G,B)\to(H,D)$ is an adjacency-preserving map $f$ with $f(B)\subseteq D$. Identify pairs admitting rooted homomorphisms in both directions and write $[A]$ for the class of $A$. The clique sum includes the empty clique.
