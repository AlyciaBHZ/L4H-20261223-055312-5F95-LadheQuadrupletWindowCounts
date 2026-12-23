# Zero and singleton counts in the first 102950 prime quadruplet intervals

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Counting prime quadruplets starting between the largest member of a given quadruplet and its double

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A401/A401787.seq

Paper 6b2afcb2f4a5b8b3774d84f3 / 5 / root

SHA-256: 8519b042793aaed9e880974fcbb7c41b93400e57ba2dcc55eb156cc29887eb05

OEIS A401787, revision 9, lines 2 to 7, list and exceptional indices, line 8, finite range, and line 13, third interval

%S A401787 0,0,1,0,1,2,3,2,2,1,1,5,9,8,7,7,7,6,5,4,4,3,5,6,10,13,13,15,14,14,14,
%T A401787 13,13,12,11,13,14,14,15,15,15,14,15,20,22,26,26,25,26,31,32,31,36,35,
%U A401787 38,39,44,43,43,43,44,44,43,44,45,46,46,47,46,47,46
%N A401787 a(n) is the number of prime quadruplets (q, q+2, q+6, q+8) with q strictly between p+8 and 2*(p+8), where p = A007530(n).
%C A401787 a(n) = 0 for n = 1, 2, 4 and for no other n <= 102950.
%C A401787 a(n) = 1 for n = 3, 5, 10, 11 and for no other n <= 102950.
%C A401787 Conjecture: a(n) >= 1 for all n >= 5. Verified for 5 <= n <= 102950.
%H A401787 Pankaj Ladhe, <a href="/A401787/b401787.txt">Table of n, a(n) for n = 1..10000</a>
%H A401787 S. Ladhe, S. Ladhe and P. Ladhe, <a href="https://doi.org/10.5281/zenodo.22286846">An Additive Closure in the Chain of Prime Quadruplets</a>, Zenodo, 2026.
%H A401787 S. Ladhe and P. Ladhe, <a href="https://github.com/SPAlgorithm/LE/tree/main/LC">lc.py: utility, checker and dataset</a>, GitHub.
%F A401787 a(n) = #{ k : A007530(n) + 8 < A007530(k) < 2*A007530(n) + 16 }.
%e A401787 For n = 3, p = 101, the largest member is 109, twice that is 218, and the only quadruplet whose first member lies strictly between 109 and 218 starts at 191, so a(3) = 1.
