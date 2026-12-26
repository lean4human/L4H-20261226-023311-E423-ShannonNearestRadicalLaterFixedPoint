# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A later fixed point for Shannon’s nearest unused sequence with distinct adjacent product radicals

## Original statement

    In Shannon’s nearest unused sequence with a shared factor and a new adjacent product radical, is there an index $n>10^7$ for which $a(n)=n$?

## Source or original work

    Scott R. Shannon suggested that further fixed points likely exist after his finite search.

## Definitions and assumptions

    Start with $a(1)=1$ and $a(2)=2$. Write $\operatorname{rad}(t)$ for the product of the distinct prime divisors of $t$. At step $n\ge3$ put $u=a(n-1)$. Among unused positive integers $x$ with $\gcd(x,u)>1$ and
    $$\operatorname{rad}(xu)\ne\operatorname{rad}(a(j)a(j+1))\quad(1\le j\le n-2),$$
    choose one minimizing $|x-u|$. In a tie choose the smaller integer.
