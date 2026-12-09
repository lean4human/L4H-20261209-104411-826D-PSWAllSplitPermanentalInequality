# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pan–Skandera–Wang’s permanental inequality at every initial split

## Original statement

    Let $A$ be a totally nonnegative real $n\times n$ matrix with $n\geq 2$, with rows and columns indexed by $[n]=\{1,\ldots,n\}$. Let $E=[n]\cap 2\mathbb Z$ and $O=[n]\setminus E$ be the even and odd index sets. For each integer $h$ with $1\leq h\leq n-1$, set $P_h=\{1,\ldots,h\}$ and $Q_h=[n]\setminus P_h=\{h+1,\ldots,n\}$. Write $A_{S,S}$ for the principal submatrix on $S$ and $\operatorname{per}$ for the permanent.
    
    Show that for every such matrix and every such split,
    $$
    \operatorname{per}(A_{E,E})\operatorname{per}(A_{O,O})
    \leq \operatorname{per}(A_{P_h,P_h})\operatorname{per}(A_{Q_h,Q_h}).
    $$

## Source or original work

    Sihong Pan, Mark Skandera, and Jiayuan Wang, Permanental Inequalities and Unit Interval Orders, EPTCS 445 (2026), pp. 139–147, DOI 10.4204/EPTCS.445.17, arXiv:2606.13162v1. Abstract, p. 139, inequality (*), and §1, p. 140, the paragraph after (1.2).

## Definitions and assumptions

    Here $n$ and $h$ are integers with $n\geq 2$ and $1\leq h<n$. Total nonnegativity means that $\det(A_{I,J})\geq 0$ for every pair $I,J\subseteq[n]$ with $|I|=|J|$, with rows and columns each listed in increasing order.
