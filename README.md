# A later fixed point for Shannon’s nearest unused sequence with distinct adjacent product radicals

## Original statement

In Shannon’s nearest unused sequence with a shared factor and a new adjacent product radical, is there an index $n>10^7$ for which $a(n)=n$?

## Source or original work

Scott R. Shannon suggested that further fixed points likely exist after his finite search.

## Definitions and assumptions

Start with $a(1)=1$ and $a(2)=2$. Write $\operatorname{rad}(t)$ for the product of the distinct prime divisors of $t$. At step $n\ge3$ put $u=a(n-1)$. Among unused positive integers $x$ with $\gcd(x,u)>1$ and
$$\operatorname{rad}(xu)\ne\operatorname{rad}(a(j)a(j+1))\quad(1\le j\le n-2),$$
choose one minimizing $|x-u|$. In a tie choose the smaller integer.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Scott R. Shannon on choosing the nearest unused integer with a new radical of an adjacent product

https://raw.githubusercontent.com/oeis/oeisdata/faa633fea89877e0ae9f325dad0f9609bc33431e/seq/A394/A394421.seq

Paper 6b2f0c7e261a73f3bc59e138 / 3 / root

SHA-256: 59777a88d0fa925e84e76c3cbed73a50f06ca32f3cf5a291bec1d283f5289784

Scott R. Shannon, OEIS A394421, revision eight, lines five through eight, the expectation of more fixed points.

%N A394421 a(1) = 1, a(2) = 2; for n > 2, a(n) is an unused number that is as close as possible to a(n-1), shares a factor with a(n-1), and rad(a(n)*a(n-1)) has not previously occurred as the rad value of the product of adjacent terms, where rad(k) = A007947(k). If two such numbers exist then the smaller is chosen.
%C A394421 The sequence uses a similar method to A392505 for choosing a(n) except here a(n) is chosen to be as close as possible to a(n-1), with preference given to the smaller value if two numbers exist that are the same distance from a(n-1).
%C A394421 The sequence consists of long runs of purely odd or even terms, the later runs often with terms separated by 2. These are interrupted with occasional runs of terms with very large drops in value, some of which end with primes. See the attached image. In the first 10^7 terms the only prime terms, in order of appearance, are 2, 7, 31, 53, 23, 83, 1847, 1223, 37, 127, 5531, and 2591, the last appearing at a(6547201). It is unknown if all numbers eventually appear.
%C A394421 In the same range the only fixed points are 1, 2, 235, and 1307939, although it is likely more exist.
