# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Egge’s Conjecture 10.10 on equal counts for three pattern-avoiding permutation classes

## Original statement

    For every integer $n\ge 0$, prove that
    
    $$|F_n(2143,1423,3124)|=|S_n(321,2143,3124)|=|S_n(231,4132,2134)|.$$

## Source or original work

    Eric S. Egge, Pattern-Avoiding Fishburn Permutations and Ascent Sequences, arXiv:2208.01484v1 (2022), §10, Conjecture 10.10, p. 37. The paper reports finite verification through $n=17$.

## Definitions and assumptions

    Write permutations of $1,\ldots,n$ in one-line notation, with the empty permutation allowed at $n=0$. A permutation $\pi$ contains a classical pattern if some subsequence has the same relative order as that pattern. It avoids the pattern when no such subsequence exists. A permutation is Fishburn if there are no indices $i,j$ with $1\le i<i+1<j\le n$ and $\pi_i=\pi_j+1<\pi_{i+1}$, equivalently if it avoids the bivincular pattern $(231,\{1\},\{1\})$. For a list $B$ of classical patterns, $S_n(B)$ denotes the permutations of length $n$ avoiding every pattern in $B$, and $F_n(B)$ denotes the Fishburn permutations among them.
