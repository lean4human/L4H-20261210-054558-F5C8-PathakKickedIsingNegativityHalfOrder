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
    
    For Bloch angles $\theta_j\in[0,\pi]$ and $\phi_j\in[0,2\pi]$ at each site, take the initial product state
    $$
    |\psi_{\theta,\phi}\rangle=
    \bigotimes_{j=0}^{L-1}
    \left(\cos(\theta_j/2)|0\rangle+
    e^{i\phi_j}\sin(\theta_j/2)|1\rangle\right).
    $$
    Call the state generic if it belongs to neither solvable class. In these angle ranges this means some $\theta_j\ne\pi/2$ and some $\theta_k\notin\{0,\pi\}$. The two sites may coincide.
    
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

    The finite chain is periodic at $J=\pi/4$ and $b=-\pi/4$. The longitudinal fields are real, with Bloch angles $\theta_j\in[0,\pi]$ and $\phi_j\in[0,2\pi]$ at each site. The generic state belongs to neither the transverse nor longitudinal solvable class. The blocks are nonempty and consecutive in cyclic order, and time counts integer Floquet periods.

## Source attribution

Authors: Tanay Pathak

Location: PDF p. 3, right column, Conjecture 1, equation (15) and the line “hold for generic states at all times t.” This target fixes Rényi order 1/2.

Tanay Pathak posed Conjecture 1 in arXiv:2603.14292v1. His early-time analytic results concern the solvable classes. The cited TrureTuring declaration refutes the universal finite-chain equality at order 1/2 with an admissible four-site generic product state at t = 1.

Previous manuscript commit: `31b810aac24da4dd3a0e10ce1d6b7e820525dd54`

## 中文题面

考虑由 $L$ 个量子比特组成的周期链，格点下标按模 $L$ 计算。记 $X_j$ 和 $Z_j$ 为作用在格点 $j$ 的泡利算符。对任意实纵向场 $h_j$，定义
$$
H_I=\frac{\pi}{4}\sum_{j=0}^{L-1} Z_j Z_{j+1}
     +\sum_{j=0}^{L-1} h_j Z_j,\qquad
H_K=-\frac{\pi}{4}\sum_{j=0}^{L-1} X_j,\qquad
U=e^{-iH_K}e^{-iH_I}.
$$

对各格点的 Bloch 角 $\theta_j\in[0,\pi]$ 和 $\phi_j\in[0,2\pi]$，取初始乘积态
$$
|\psi_{\theta,\phi}\rangle=
\bigotimes_{j=0}^{L-1}
\left(\cos(\theta_j/2)|0\rangle+
e^{i\phi_j}\sin(\theta_j/2)|1\rangle\right).
$$
一般态指既不属于横向类也不属于纵向类的态。在上述角度范围内，这等价于存在格点 $j$ 使 $\theta_j\ne\pi/2$，且存在格点 $k$ 使 $\theta_k\notin\{0,\pi\}$。这两个格点可以相同。

将周期链依循环顺序分成 $A,B,C$ 三个非空连续区块，并取整数 Floquet 时刻 $t\in\mathbb Z$。定义
$$
|\psi(t)\rangle=U^t|\psi_{\theta,\phi}\rangle,\quad
\rho_{AB}(t)=\operatorname{Tr}_C |\psi(t)\rangle\langle\psi(t)|,\quad
\rho_A(t)=\operatorname{Tr}_B\rho_{AB}(t),\quad
\rho_B(t)=\operatorname{Tr}_A\rho_{AB}(t).
$$
记 $\mathcal E(t)=\log\|\rho_{AB}(t)^{T_B}\|_1$，其中 $T_B$ 表示在计算基下对 $B$ 作部分转置，$\|M\|_1=\operatorname{Tr}\sqrt{M^\dagger M}$ 为迹范数。半阶 Rényi 熵和互信息定义为
$$
S_{1/2}(\rho)=2\log\operatorname{Tr}\sqrt{\rho},\qquad
I_{A:B}^{(1/2)}(t)=S_{1/2}(\rho_A(t))+S_{1/2}(\rho_B(t))-S_{1/2}(\rho_{AB}(t)).
$$

对于上述任意链长、纵向场、一般乘积态、三分区和整数时刻，是否都有精确等式 $2\mathcal E(t)=I_{A:B}^{(1/2)}(t)$？这是 Pathak 猜想 1 在有限链上取 $\alpha=1/2$ 的特化。

## 中文假设

有限周期链取 $J=\pi/4$ 和 $b=-\pi/4$。纵向场为实数，各格点 Bloch 角满足 $\theta_j\in[0,\pi]$ 和 $\phi_j\in[0,2\pi]$。一般态既不属于横向可解态类，也不属于纵向可解态类。三个区块沿周期链依次相接且非空，时间以 Floquet 周期为单位取整数。
