# Does De Vlieger’s sequence of paired prime multiples reach every eligible integer

## Original statement

Does the lexicographically least sequence contain every eligible integer? Equivalently, is it a permutation of all positive integers that are neither squarefree nor powerful?

## Source or original work

Michael De Vlieger proposed this conjecture in June 2026. Bernard Schott recorded the set of eligible values. Open Math Agents contains a statement by max-otc and partial results by jh005479-sudo and MBimrose.

## Definitions and assumptions

Call a positive integer eligible if its prime factorization has one exponent at least two and another equal to one. Consider infinite sequences of distinct eligible integers. For each prime $p$, every maximal run of consecutive multiples of $p$ must have length exactly two, including runs starting at the first term. Take the lexicographically least of these sequences, comparing at the first difference.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Michael De Vlieger on pairs of consecutive multiples in a greedy sequence

https://raw.githubusercontent.com/oeis/oeisdata/539e9c691cf8155b3c1aee211f57bd15f6acab75/seq/A397/A397128.seq

Paper 6b2f7b8dd1b735231f1fc2af / 3 / root

SHA-256: eb34974b4ee63f80110dae27f6f13c270eacf33a882fd45f08f205a5320d6917

Michael De Vlieger, OEIS A397128, revision twelve, lines five and thirteen, the permutation conjecture.

%N A397128 Lexicographically earliest sequence of distinct numbers k that are neither squarefree nor powerful (k in A332785), such that for any prime p, any run of consecutive multiples of p has length exactly 2.
%C A397128 Like A280864, this sequence can be partitioned into blocks on the occasion of coprime a(j) and a(j+1).
%C A397128 This sequence eliminates the confinement of a certain class of number (wherein the class is related to prime power decomposition) to the first or last terms in a block. In s = A280864, for instance, prime powers may only occur at the beginning or end of a block, that is, such that s(n) is coprime to at least one of s(n-1) or s(n+1).
%C A397128 This said, this sequence preserves the following qualities pertinent to A280864:
%C A397128 A.) Terms a(j) that are coprime to a neighbor (at the beginning or end of a block) are such that rad(a(j)) divides the other neighbor (where rad = A007947),
%C A397128 B.) Terms a(n) that are noncoprime to both neighbors (i.e., in the middle of a block) are such that rad(a(j)) divides neither neighbor.
%C A397128 Duplex blocks {k,m} have rad(k) = rad(m), and apart from the first, {12,18}, k | m. Are there any other duplex blocks such that rad(k) = rad(m) yet k does not divide m?
%C A397128 Agrees with A397127 through a(9); A397127(10) = 36, which is forbidden in this sequence.
%C A397128 Conjecture: permutation of A332785.
