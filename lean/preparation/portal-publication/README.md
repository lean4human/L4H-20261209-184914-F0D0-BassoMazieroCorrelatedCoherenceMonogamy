# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Basso–Maziero’s monogamy conjecture for ℓ₁-norm correlated coherence

## Original statement

    Let $A,B,C$ be finite-dimensional quantum systems of positive local dimensions. Choose an orthonormal basis in each system and use the induced product bases. For a unit vector $\psi\in H_A\otimes H_B\otimes H_C$, let $\rho_{ABC}=|\psi\rangle\langle\psi|$ and let $\rho_S$ be its partial trace onto $S\subseteq\{A,B,C\}$. Write $C_{\ell_1}(\sigma)=\sum_{i\ne j}|\sigma_{ij}|$ in the relevant product basis. For two disjoint blocks $X,Y$, define $C^c_{\ell_1}(\rho_{X|Y})=C_{\ell_1}(\rho_{XY})-C_{\ell_1}(\rho_X)-C_{\ell_1}(\rho_Y)$.
    
    Does every such pure state satisfy
    $$
    C^c_{\ell_1}(\rho_{A|BC})\ge C^c_{\ell_1}(\rho_{AB})+C^c_{\ell_1}(\rho_{AC})?
    $$
    Here $C^c_{\ell_1}(\rho_{AB})$ and $C^c_{\ell_1}(\rho_{AC})$ use the bipartitions $A|B$ and $A|C$. Equivalently, the conjecture is that the difference in Eq. (33) is always nonnegative,
    $$
    0\le C_{\ell_1}(\rho_{ABC})+C_{\ell_1}(\rho_A)+C_{\ell_1}(\rho_B)+C_{\ell_1}(\rho_C)-\bigl(C_{\ell_1}(\rho_{AB})+C_{\ell_1}(\rho_{AC})+C_{\ell_1}(\rho_{BC})\bigr).
    $$

## Source or original work

    Basso and Maziero, arXiv:2006.14037v2 (2020), Section III.A, p. 6, conjecture immediately before Eq. (41).

## Definitions and assumptions

    The three local dimensions are arbitrary positive integers. The state is pure with $\langle\psi,\psi\rangle=1$. All density matrices are expressed using the chosen local bases. The conjecture allows arbitrary phases in the amplitudes of $\psi$.
