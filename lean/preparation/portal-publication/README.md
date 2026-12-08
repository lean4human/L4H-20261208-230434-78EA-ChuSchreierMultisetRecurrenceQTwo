# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Schreier-type multiset recurrence for (s,p,q) = (2,1,2)

## Original statement

    Let $a_n=|A^{(2)}_{1,2,n}|$ for $n\ge 1$. Prove that $a_1=1$, $a_2=2$, $a_3=4$, and that for every integer $n\ge 4$, $a_n=a_{n-1}+2a_{n-2}+a_{n-3}$.

## Source or original work

    Hùng Việt Chu, Yubo Geng, Julian King, Steven J. Miller, Garrett Tresch, and Zachary Louis Vasseur, Linear Recurrences from Counting Schreier-Type Multisets, Integers 26 (2026), #A53, DOI 10.5281/zenodo.19949535. Section 5, Further Investigations, printed p. 19, first item under “Below are the data and conjectured recurrences we gather.” The same item appears in the 2025 preprint.

## Definitions and assumptions

    For each positive integer $n$, take a ground multiset with two copies of each integer $1,\ldots,n-1$ and one copy of $n$. The family $A^{(2)}_{1,2,n}$ consists of its submultisets $F$ that contain $n$ and satisfy $2\min F\ge |F|$. The count $|F|$ includes multiplicity. Each distinct admissible submultiset contributes one to $a_n$.
