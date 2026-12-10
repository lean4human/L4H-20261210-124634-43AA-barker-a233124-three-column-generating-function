# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s generating-function conjecture for three-column six-colour arrays (OEIS A233124)

## Original statement

    Let $a(n)$ count the arrays satisfying the rules below. Prove that their ordinary generating function satisfies the following identity of formal power series.
    
    $$
    \sum_{n\ge 1} a(n)x^n
    =\frac{x(3-64x+192x^2)}{(1-8x)(1-40x+128x^2)}.
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233124 (4 December 2013), with conjectures contributed by Colin Barker (19 March 2018). OEIS A233124, rev. 7, FORMULA (%F), “G.f.” line in Colin Barker’s conjectures dated 19 March 2018. NAME (%N) and OFFSET (%O) define the count and its starting index.

## Definitions and assumptions

    For each integer $n\ge 1$, the array has $n$ rows and exactly three columns, with entries in $\{0,1,2,3,4,5\}$. Two cells are adjacent if they are consecutive in the same row or in the same column. Adjacent entries $u,v$ must satisfy $u\ne v$ and $u+v\ne 5$. The top-left entry is $0$.
    
    In row-major order, read the rows from top to bottom and each row from left to right. Every occurrence of $2$, $3$, or $4$ must have an earlier $1$, and every occurrence of $3$ must also have an earlier $2$. Colours may be absent.
