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

## Source attribution

Authors: Colin Barker

Location: OEIS A233253, rev. 7, NAME, OFFSET (1,1), and FORMULA, the line beginning “Empirical g.f.” credited to Colin Barker, 11 October 2018.

R. H. Hardin defined the arrays in 2013. Colin Barker contributed the empirical generating function on 11 October 2018. The fixed Trureturing five-column strip theorem proves the identity for the literal count at every height.

Previous manuscript commit: `0615c451a5d9bde94d2255946187b0f9376624c9`

## 中文题面

对于符合下列条件的 $n\times 5$ 数组，Colin Barker 提出的普通生成函数是否给出其计数 $a(n)$？
$$
\sum_{n\ge 1} a(n)x^n
=\frac{4x(9-1120x+30720x^2)}{(1-32x)(1-480x+18432x^2)}.
$$
这里比较的是 $\mathbb{Z}[[x]]$ 中的形式幂级数。分母的常数项为 $1$，因此在该环中可逆。

等价地，前三项计数分别为 $36$、$13952$ 和 $6049792$，且对每个整数 $n\ge 4$ 均有
$$a(n)=512a(n-1)-33792a(n-2)+589824a(n-3).$$
