# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s generating-function conjecture for five-column six-colour arrays (OEIS A233253)

## Original statement

    Does the count $a(n)$ of admissible $n\times 5$ arrays satisfy Colin Barker’s proposed ordinary generating function?
    $$
    \sum_{n\ge 1} a(n)x^n
    =\frac{4x(9-1120x+30720x^2)}{(1-32x)(1-480x+18432x^2)}.
    $$
    The equality is in $\mathbb{Z}[[x]]$. The denominator has constant coefficient $1$, so the quotient is defined as a formal power series.
    
    Equivalently, the first three counts are $36$, $13952$ and $6049792$, and for every integer $n\ge 4$,
    $$a(n)=512a(n-1)-33792a(n-2)+589824a(n-3).$$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233253 (2013), rev. 7, NAME and OFFSET. Colin Barker, FORMULA, “Empirical g.f.”, 11 October 2018.

## Definitions and assumptions

    For each $n\ge 1$, let $a(n)$ count the arrays $A=(A_{i,j})$ with row indices $0\le i<n$, column indices $0\le j<5$, and entries in $\{0,1,2,3,4,5\}$. Require $A_{0,0}=0$. On every horizontal pair $(i,j),(i,j+1)$ and every antidiagonal pair $(i,j+1),(i+1,j)$ whose cells lie in the array, the two entries must differ and their sum must differ from $5$.
    
    Read the rows from top to bottom and each row from left to right. Every occurrence of $2$, $3$ or $4$ must have an earlier $1$, and every occurrence of $3$ must also have an earlier $2$. A colour may be absent. Count each array satisfying these rules once. Take $a(0)=0$ when forming the series.
