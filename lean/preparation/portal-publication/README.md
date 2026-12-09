# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Continuous orthogonality measure for a Fibonacci-positive specialization (Petrov–Scott Problem 10.5)

## Original statement

    Does there exist a Fibonacci-positive specialization $(\vec x,\vec y)$ whose associated orthogonality measure on $[0,\infty)$ is continuous? More explicitly, seek a Borel probability measure $\nu$ on $[0,\infty)$ with finite moments of every order and $\nu(\{t\})=0$ for every $t\ge 0$. The polynomials determined by
    $$
    P_0(t)=1,\qquad P_1(t)=t-x_1,\qquad
    P_{n+1}(t)=(t-x_{n+1})P_n(t)-y_nP_{n-1}(t)\quad(n\ge 1)
    $$
    must be pairwise orthogonal in $L^2(\nu)$.

## Source or original work

    Leonid Petrov and Jeanne Scott, Random Fibonacci words via clone Schur functions, arXiv:2412.21126v2 (14 August 2025). Forum of Mathematics, Sigma 14 (2026), e15, DOI 10.1017/fms.2025.10165. §10.6.3, Problem 10.5, p. 53. The partial result follows on p. 54.

## Definitions and assumptions

    The specialization consists of real sequences $\vec x=(x_1,x_2,\ldots)$ and $\vec y=(y_1,y_2,\ldots)$. It is Fibonacci positive if $s_w(\vec x\mid\vec y)>0$ for every finite word $w$ on $\{1,2\}$, using the biserial clone Schur functions in Definition 2.5. Equivalently, require $A_n>0$ for every $n\ge 0$ and $B_k(r)>0$ for every $k,r\ge 0$, as in §4.1. The determinant $A_n$ has size $n$, with diagonal $x_i$, superdiagonal $y_i$ and subdiagonal $1$, and $A_0=1$. The determinant $B_k(r)$ has size $k+1$, with first row $(y_{r+1},x_{r+1}y_{r+2},0,\ldots)$ truncated to that size. Its remaining rows, indexed by $i=2,\ldots,k+1$, have diagonal $x_{r+i+1}$, superdiagonal $y_{r+i+1}$ and subdiagonal $1$, with entries outside the matrix omitted.
