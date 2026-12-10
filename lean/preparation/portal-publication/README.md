# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s three-column permutation array conjecture (OEIS A222001)

## Original statement

    For each positive integer $n$, let $a(n)$ count the $n\times 3$ arrays in which each row is a permutation of $1,2,3$. A descent in a row $(r_1,r_2,r_3)$ is a position $j\in\{1,2\}$ with $r_j>r_{j+1}$.
    
    Reading the rows from top to bottom, require the number of descents to be nondecreasing and the rows themselves to be nonincreasing in lexicographic order. Rows may repeat.
    
    Prove Barker’s conjecture that for every positive integer $n$,
    
    $$a(n)=2+\frac{(n+1)(n+2)(n+3)}{6}.$$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A222001, entry dated February 3, 2013. The closed form is attributed to Colin Barker under “Conjectures” in FORMULA, dated August 14, 2018.

## Definitions and assumptions

    The row count $n$ is at least $1$. Lexicographic order uses $1<2<3$ and compares entries from left to right. Arrays are counted with their given row indices.
