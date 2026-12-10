# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pathak’s Conjecture 1 on negativity and half-order Rényi mutual information in the kicked Ising chain

## Original statement

    Consider a periodic chain of $L$ qubits, with sites indexed modulo $L$. Let $X_j$ and $Z_j$ be the Pauli operators acting on site $j$. For arbitrary real longitudinal fields $h_j$, define
    $$
    H_I=\frac{\pi}{4}\sum_{j=0}^{L-1} Z_j Z_{j+1}
         +\sum_{j=0}^{L-1} h_j Z_j,\qquad
    H_K=-\frac{\pi}{4}\sum_{j=0}^{L-1} X_j,\qquad
    U=e^{-iH_K}e^{-iH_I}.
    $$
    
    For real site parameters $\theta_j,\phi_j$, take the initial product state
    $$
    |\psi_{\theta,\phi}\rangle=
    \bigotimes_{j=0}^{L-1}
    \left(\cos(\theta_j/2)|0\rangle+
    e^{i\phi_j}\sin(\theta_j/2)|1\rangle\right).
    $$
    Use the genericity condition that some $\theta_j\ne\pi/2$ and some $\theta_k\notin\{0,\pi\}$. The two sites may coincide.
    
    Let $A,B,C$ be three consecutive nonempty blocks in cyclic order, covering the chain, and let $t\in\mathbb Z$ be a Floquet time. Set
    $$
    |\psi(t)\rangle=U^t|\psi_{\theta,\phi}\rangle,\quad
    \rho_{AB}(t)=\operatorname{Tr}_C |\psi(t)\rangle\langle\psi(t)|,\quad
    \rho_A(t)=\operatorname{Tr}_B\rho_{AB}(t),\quad
    \rho_B(t)=\operatorname{Tr}_A\rho_{AB}(t).
    $$
    Write $\mathcal E(t)=\log\|\rho_{AB}(t)^{T_B}\|_1$, where $T_B$ is the partial transpose on $B$ in the computational basis and $\|M\|_1=\operatorname{Tr}\sqrt{M^\dagger M}$. The half-order Rényi entropy and mutual information are
    $$
    S_{1/2}(\rho)=2\log\operatorname{Tr}\sqrt{\rho},\qquad
    I_{A:B}^{(1/2)}(t)=S_{1/2}(\rho_A(t))+S_{1/2}(\rho_B(t))-S_{1/2}(\rho_{AB}(t)).
    $$
    
    For every such chain, choice of fields, generic product state, block partition and integer time, does the exact equality $2\mathcal E(t)=I_{A:B}^{(1/2)}(t)$ hold? This is the finite-chain $\alpha=1/2$ specialization of Pathak's Conjecture 1.

## Source or original work

    Tanay Pathak, Mixed-State Entanglement in a Minimal Model of Quantum Chaos, arXiv:2603.14292v1 (15 March 2026). Conjecture 1, p. 3, equation (15), DOI 10.48550/arXiv.2603.14292.

## Definitions and assumptions

    The finite chain is periodic at $J=\pi/4$ and $b=-\pi/4$. The longitudinal fields and product-state angle parameters are real. The genericity condition excludes the all-transverse and all-longitudinal angle patterns. The blocks are nonempty and consecutive in cyclic order, and time counts integer Floquet periods.
