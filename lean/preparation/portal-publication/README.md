# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Tavakoli–Morelli Conjecture 1 on trace norms for symmetric informationally complete measurements and complete mutually unbiased bases

## Original statement

    Let $d_A,d_B\geq 2$ be independent integers, possibly unequal, and let $\rho_{AB}\succeq 0$ with $\operatorname{tr}(\rho_{AB})=1$ on $\mathbb C^{d_A}\otimes\mathbb C^{d_B}$. Assume both kinds of measurement exist in each dimension, and choose a local SIC and a complete set of MUBs arbitrarily on each side.
    
    In dimension $d$, a symmetric informationally complete (SIC) measurement has $d^2$ effects built from unit vectors $\psi_i$ satisfying
    $$
    E_i=\frac{1}{d}|\psi_i\rangle\langle\psi_i|,\qquad |\langle\psi_i,\psi_j\rangle|^2=\frac{1}{d+1}\quad(i\ne j).
    $$
    The effects sum to the identity. A complete set of mutually unbiased bases (MUBs) consists of $d+1$ orthonormal bases $\{g_a^\ell\}_{a=1}^d$ with rank-one projectors and cross-basis overlaps given by
    $$
    G_{\ell a}=|g_a^\ell\rangle\langle g_a^\ell|,\qquad |\langle g_a^\ell,g_b^k\rangle|^2=\frac{1}{d}\quad(\ell\ne k).
    $$
    
    For the chosen families on $A$ and $B$, form the rectangular joint-outcome tables
    $$
    P_{ij}=\operatorname{tr}\bigl(\rho_{AB}(E_i^A\otimes E_j^B)\bigr),\qquad Q_{(\ell,a),(k,b)}=\operatorname{tr}\bigl(\rho_{AB}(G_{\ell a}^A\otimes G_{kb}^B)\bigr).
    $$
    Here $P$ is $d_A^2\times d_B^2$ and $Q$ is $d_A(d_A+1)\times d_B(d_B+1)$. Each entry of $Q$ is conditional on the corresponding basis pair. The trace norm $\|X\|_{\mathrm{tr}}$ is the sum of the singular values of $X$. Set
    $$
    K=\sqrt{d_A(d_A+1)}\sqrt{d_B(d_B+1)}.
    $$
    
    Does
    $$
    \|Q\|_{\mathrm{tr}}=K\|P\|_{\mathrm{tr}}
    $$
    hold for every such state and every choice of the four local families?

## Source or original work

    Armin Tavakoli and Simon Morelli, Enhanced Schmidt number criteria based on correlation trace norms, arXiv:2402.09972v2 (17 December 2024), Phys. Rev. A 110, 062417 (2024), DOI 10.1103/PhysRevA.110.062417. Section III.D, Conjecture 1, printed and PDF p. 6. Appendix B, Eqs. (B4)–(B8), printed and PDF pp. 9–10. In the local-projective-measurement example the scaled SIC norm increases from 2 to 3 on each branch.

## Definitions and assumptions

    Let $d_A,d_B\geq 2$ be independent integers, possibly unequal, and let $\rho_{AB}\succeq 0$ with $\operatorname{tr}(\rho_{AB})=1$ on $\mathbb C^{d_A}\otimes\mathbb C^{d_B}$. Assume both kinds of measurement exist in each dimension, and choose a local SIC and a complete set of MUBs arbitrarily on each side.
