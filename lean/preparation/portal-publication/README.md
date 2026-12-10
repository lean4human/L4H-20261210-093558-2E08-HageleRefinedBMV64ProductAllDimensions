# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hägele’s refined Bessis–Moussa–Villani product trace lower bound at (6,4) in all finite dimensions

## Original statement

    For every positive integer $d$, let $A,B\in M_d(\mathbb C)$ be positive semidefinite. Let $\mathcal W_{6,4}$ be the set of all $\binom{10}{4}=210$ ordered words with six copies of the first letter and four copies of the second. Write $w(A,B)$ for the product obtained by substituting $A$ and $B$ for the two letters and multiplying in order. Does every such pair satisfy
    
    $$
    \operatorname{Tr}\bigl((A^{3/2}B)^4\bigr) \le \frac{1}{210}\sum_{w\in\mathcal W_{6,4}}\operatorname{Tr}\bigl(w(A,B)\bigr).
    $$

## Source or original work

    Daniel Hägele, arXiv:2611.00129v1, §1, p. 2, inequality $(E_{n,m})$ with $(n,m)=(6,4)$. Theorem 2 covers this pair for $d\le 2$. Lemma 2 on p. 3 gives the implication to the exponential lower bound $(L_{6,4})$.

## Definitions and assumptions

    The trace is the ordinary unnormalized matrix trace. The power $A^{3/2}$ is defined by the spectral theorem and allows singular $A$. Both traces being compared are real. Reversing each word pairs its trace with the complex conjugate, and cyclicity gives $\operatorname{Tr}((A^{3/2}B)^4)=\operatorname{Tr}((A^{3/4}BA^{3/4})^4)$. Lean compares their real parts, clears the factor $1/210$, and includes the zero-dimensional case, where both sides vanish.
