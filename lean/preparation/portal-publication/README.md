# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Complete minimum-weight range of ternary first-order sum-free codes

## Original statement

    For each integer $n\ge 2$, put $V=\mathbb F_3^n$. A map $f\colon V\to V$ is first-order sum-free, denoted by $\operatorname{SumFree}_1(f)$, if
    $$
    \sum_{t\in\mathbb F_3}f(a+tu)\ne 0
    $$
    for every $a\in V$ and $u\in V\setminus\{0\}$.
    
    Write $f=(f_1,\ldots,f_n)$. Let $C_1(f)$ be the kernel over $\mathbb F_3$ of the parity-check matrix from Equation Four dot Seven of the paper, with columns indexed by every $x\in V$ and rows given by the evaluations of $1,x_1,\ldots,x_n,f_1,\ldots,f_n$. Thus
    $$
    C_1(f)=\left\{w\colon V\to\mathbb F_3\ \middle|\ \sum_{x\in V}w(x)=0,\quad\sum_{x\in V}w(x)x=0,\quad\sum_{x\in V}w(x)f(x)=0\right\}.
    $$
    For a word $w$, let $\operatorname{wt}(w)=\lvert\{x\in V:w(x)\ne 0\}\rvert$. Define
    $$
    d(f)=\inf_{0\ne w\in C_1(f)}\operatorname{wt}(w)\in\mathbb N\cup\{\infty\},
    $$
    with the empty infimum equal to $\infty$.
    
    Determine the complete range of minimum weights in each admissible input dimension. Prove that for every integer $n\ge 2$ and every $d\in\mathbb N\cup\{\infty\}$,
    $$
    \bigl(\exists f\colon\mathbb F_3^n\to\mathbb F_3^n,\ \operatorname{SumFree}_1(f)\land d(f)=d\bigr)
    \quad\Longleftrightarrow\quad d=4\ \lor\ d=5.
    $$

## Source or original work

    Xiang-Dong Hou and Shujun Zhao, Further Results on Sum-Freedom of Binary and q-ary Functions, arXiv:2609.31489v1, 2026. Section Four, subsection Two, printed and PDF page fourteen, the second unnumbered question immediately after Theorem Four dot Six. This is the minimum-weight part for ternary first-order maps in every admissible dimension.

## Definitions and assumptions

    The field size and sum-freedom order are fixed at $q=3$ and $s=1$. The only dimension restriction is $n\ge 2$. All $3^n$ points, including zero, index code coordinates. Every map satisfying the stated line-sum condition is allowed. The minimum weight is valued in the extended natural numbers.
