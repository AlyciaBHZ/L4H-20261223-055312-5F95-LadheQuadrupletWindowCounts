# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zero and singleton counts in the first 102950 prime quadruplet intervals

## Original statement

    Call $p$ a start if $p,p+2,p+6,p+8$ are all prime. List the starts in increasing order as $p_1,p_2,\ldots$ for as long as they exist, beginning with $5,11,101,191,821$. For each existing $p_n$ define
    $$a(n)=\#\{q:q\text{ is a start},\ p_n+8<q<2(p_n+8)\}.$$
    
    For $1\le n\le102950$ the start $p_n$ exists and
    $$a(n)=0\iff n\in\{1,2,4\},\qquad a(n)=1\iff n\in\{3,5,10,11\}.$$
    The values from $a(1)$ to $a(71)$ in order are
    
    $(0,0,1,0,1,2,3,2,2,1,1)$
    
    $(5,9,8,7,7,7,6,5,4,4,3)$
    
    $(5,6,10,13,13,15,14,14,14,13,13)$
    
    $(12,11,13,14,14,15,15,15,14,15,20)$
    
    $(22,26,26,25,26,31,32,31,36,35,38)$
    
    $(39,44,43,43,43,44,44,43,44,45,46)$
    
    $(46,47,46,47,46)$
    
    For $n=3$ the start is $101$, the top member is $109$, its double is $218$, and the open interval $(109,218)$ contains just the start $191$.

## Source or original work

    Pankaj Ladhe gave the values, example and finite ranges in A401787. Shubham, Saloni and Pankaj Ladhe discuss the counts in their joint paper.

## Definitions and assumptions

    The index begins at $1$. Only the first member $q$ of a counted quadruplet must lie in the open interval. No upper bound is imposed on $q+8$ separately.
