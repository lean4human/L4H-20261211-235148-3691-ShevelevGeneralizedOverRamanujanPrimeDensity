# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Density of generalized over-Ramanujan primes

## Original statement

    For every real $v>1$, let $\pi_{R'_v}(x)$ count the $v$-over-Ramanujan primes at most $x$. Shevelev conjectures that
    $$\lim_{x\to\infty}\frac{\pi_{R'_v}(x)}{\pi(x)}=1-e^{-(v-1)}.$$

## Source or original work

    Vladimir Shevelev, Ramanujan and Labos Primes, Their Generalizations, and Classifications of Primes, Journal of Integer Sequences 15 (2012), Article 12.5.4, Section 10, Conjecture 38, equation 42, page 14. The defining conditions appear in Definition 33 and equation 31.

## Definitions and assumptions

    Let $\pi(x)$ be the number of primes at most the real number $x$. If $v=r/q$ for primes $r$ and $q$, put $\kappa(v)=r$. Otherwise put $\kappa(v)=0$.
    
    A prime $p$ is $v$-over-Ramanujan if $p>\max\{2v,\kappa(v)\}$ and the open interval $(p,vb)$ contains a prime, where $a$ and $b$ are the consecutive primes with $a<p/v<b$.
