# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rakić’s Theorem 2.13 over unital associative rings

## Original statement

    For $x,y\in R$, write $G(x,y)$ when $xyx=x$, $yxy=y$, and $xy=yx$. This says that $y$ is a group inverse of $x$. Write $a\le^- b$ when there exists $w\in R$ with $awa=a$, $wa=wb$, and $aw=bw$.
    
    For every unital associative ring $R$ and every $a,b,\alpha,\beta\in R$ with $G(a,\alpha)$ and $G(b,\beta)$, does the following equivalence hold?
    $$
    \bigl(a\le^- b\ \text{and}\ G(b-a,\beta-\alpha)\bigr)
    \quad\Longleftrightarrow\quad
    \bigl(a^3=aba=ab^2=b^2a\ \text{and}\ (b-a)^3=b^3-a^3\bigr)?
    $$

## Source or original work

    Dragan S. Rakić, A Square Analogue of the Diamond Order and a Unified Approach to the Plus Order, arXiv:2611.34245v1 (25 November 2026), §4, p. 33. Theorem 2.13 on p. 11 states the matrix equivalence. The group inverse and minus order are defined in §1, p. 3.

## Definitions and assumptions

    The ring $R$ may be noncommutative and may be the zero ring. The group inverses $\alpha$ of $a$ and $\beta$ of $b$ are given by the three equations defining $G$. The group inverse of $b-a$ is required on the left side of the equivalence, where its specified value is $\beta-\alpha$.
