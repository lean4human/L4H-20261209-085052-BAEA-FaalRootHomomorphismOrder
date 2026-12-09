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

## Source attribution

Authors: Hossein Teimoori Faal

Location: arXiv:2602.24151v1, §7, Open Problems, item 6, first question (p. 18). Definition 2.1 and §2.3 (p. 4) specify the polynomial and root convention.

Teimoori Faal posed the question in the cited preprint. The pinned TrureTuring formalization gives two singleton-marked connected graphs with mutual root comparisons for all positive real parameters and no homomorphism in one direction. Their bivariate polynomials coincide, which also gives both comparisons at y = 0.

Previous manuscript commit: `2940323724d56b4303b09d61e9877a9fe2ed301a`

## 中文题面

对带标记图对 $A=(G,B)$，定义
$$C_B(G;x,y)=\sum_{K\subseteq V(G),\ K\text{ 为团}}x^{|K|}y^{|K\cap B|}.$$
对每个实数 $y\in[0,1]$，令 $\zeta_A(y)$ 为 $C_B(G;x,y)$ 关于 $x$ 的最大负实根。没有负实根时，取值 $-\infty$。

这些根值能否诱导与带标记图同态相容的偏序？按根函数的逐点弱比较，具体问题是在互有带标记图同态的等价类上，是否存在反对称关系 $R$，使得任意带标记图对 $A,A'$ 满足如下条件：若对一切 $y\in[0,1]$ 都有 $\zeta_A(y)\le\zeta_{A'}(y)$，则 $R([A],[A'])$。保留所有这些比较的偏序必须满足这一反对称性要求。
