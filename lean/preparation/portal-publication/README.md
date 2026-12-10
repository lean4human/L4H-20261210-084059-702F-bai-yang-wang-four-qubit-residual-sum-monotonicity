# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bai–Yang–Wang conjecture on the monotonicity of the four-qubit residual-correlation sum

## Original statement

    For a normalized four-qubit pure state $\psi$, label the qubits $A,B,C,D$. Let $\tau_k$ be the linear entropy of the one-qubit reduction at $k$ and $C_{pq}$ the Wootters concurrence of the two-qubit reduction at $\{p,q\}$. Define the residual-correlation sum in Eq. (7) by
    $$M(\psi)=\sum_{k\in\{A,B,C,D\}}\tau_k-2\sum_{p<q}C_{pq}^2,$$
    where the second sum runs over the six unordered pairs.
    
    Bai, Yang, and Wang conjectured that $M$ is an entanglement monotone. In the one-step formulation, for every such $\psi$ and every finite complete instrument on qubit $A$, let $p_j$ and $\phi_j$ be its outcome probabilities and normalized post-measurement pure states. The conjectured inequality is
    $$\sum_{j:p_j>0}p_jM(\phi_j)\le M(\psi).$$
    The sum $M$ is invariant under qubit permutations, so testing the one-step inequality on $A$ covers each choice of qubit.

## Source or original work

    Yan-Kui Bai, Dong Yang, and Z. D. Wang, Multipartite quantum correlation and entanglement in four-qubit pure states, Phys. Rev. A 76, 022336 (2007), DOI 10.1103/PhysRevA.76.022336, arXiv:quant-ph/0703098v2. §II.C, p. 4, Eq. (7) and the next paragraph beginning “Nevertheless, we conjecture that the correlation M is an entanglement monotone”.

## Definitions and assumptions

    The input is a unit vector in $(\mathbb C^2)^{\otimes 4}$. Write $\rho_k$ and $\rho_{pq}$ for the one- and two-qubit reduced density matrices obtained from $\lvert\psi\rangle\langle\psi\rvert$ by partial trace. Then
    $$\tau_k=2\bigl(1-\operatorname{tr}(\rho_k^2)\bigr),\qquad C_{pq}=\max\{0,\sqrt{\lambda_1}-\sqrt{\lambda_2}-\sqrt{\lambda_3}-\sqrt{\lambda_4}\},$$
    where $\lambda_1\ge\lambda_2\ge\lambda_3\ge\lambda_4\ge0$ are the eigenvalues with multiplicity of $\rho_{pq}(\sigma_y\otimes\sigma_y)\overline{\rho_{pq}}(\sigma_y\otimes\sigma_y)$. Here $\sigma_y=\begin{pmatrix}0&-i\\ i&0\end{pmatrix}$, and the bar denotes entrywise conjugation in the computational basis.
    
    The instrument is a finite family of $2\times2$ complex Kraus matrices $K_j$ with $\sum_j K_j^\dagger K_j=I_2$. Let $V_j=K_j\otimes I_{BCD}$. Then $p_j=\|V_j\psi\|^2$ and $\phi_j=V_j\psi/\sqrt{p_j}$ for $p_j>0$. Each outcome of probability zero contributes zero.
