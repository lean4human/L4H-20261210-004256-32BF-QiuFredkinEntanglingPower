# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Qiu–Song–Chen conjecture on entanglement generation of the four-qubit Fredkin gate across AD:BC

## Original statement

    Let $A,B,C,D$ be qubits, and let $S_2$ be the SWAP gate on two qubits, defined by $S_2|c,d\rangle=|d,c\rangle$. The four-qubit Fredkin gate is
    $$
    F_4=(|00\rangle\langle00|+|01\rangle\langle01|+|10\rangle\langle10|)_{AB}\otimes I_{CD}
    +|11\rangle\langle11|_{AB}\otimes(S_2)_{CD}.
    $$
    For each $X\in\{A,B,C,D\}$, attach a finite-dimensional local auxiliary system $R_X$ and choose a unit vector $|\psi_X\rangle\in\mathcal H_X\otimes\mathcal H_{R_X}$. Write
    $$
    |\Phi\rangle=(F_4\otimes I_R)(|\psi_A\rangle\otimes|\psi_B\rangle\otimes|\psi_C\rangle\otimes|\psi_D\rangle),
    \qquad
    \rho_{AD}=\operatorname{Tr}_{BR_BCR_C}(|\Phi\rangle\langle\Phi|),
    $$
    where $I_R$ is the identity on all auxiliary systems. Thus $\rho_{AD}$ is the reduced state on $AR_ADR_D$. Let $S(\rho)=-\operatorname{Tr}(\rho\log_2\rho)$, with $0\log_2 0=0$. Define the entanglement generation across this bipartition by
    $$
    K_{AD:BC}(F_4)=\sup_{\{R_X,\psi_X\}} S(\rho_{AD}),
    $$
    where the supremum ranges over all these finite-dimensional auxiliary systems and unit vectors. The paper obtains $2\le K_{AD:BC}(F_4)\le\log_2 5$.
    
    Prove or disprove Conjecture 21.
    $$
    K_{AD:BC}(F_4)=2.
    $$
    The value is measured in ebits.

## Source or original work

    Xinyu Qiu, Zhiwei Song and Lin Chen, Multipartite entangling power by von Neumann entropy, arXiv:2410.15253v1 (2024). Published as Phys. Rev. A 111, 022407 (2025), DOI 10.1103/PhysRevA.111.022407. §V, p. 9, Conjecture 21, following Case 4 of the four-qubit Fredkin gate analysis. Entanglement generation and the local auxiliary systems are defined in §II, p. 2, and §III A, Definition 4, p. 3.

## Definitions and assumptions

    All four physical systems are qubits. Each auxiliary system may have any positive finite dimension. The input is a tensor product of normalized pure states of the four parties including their respective auxiliary systems. The Fredkin gate acts trivially on the auxiliary systems. The entropy is taken across $AR_ADR_D:BR_BCR_C$ in base two.
