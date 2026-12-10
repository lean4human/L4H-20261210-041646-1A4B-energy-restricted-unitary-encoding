# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Roch i Carceller–Tavakoli question on unitary encoding in energy-restricted quantum communication

## Original statement

    Let $X,Y,B$ be finite sets of Alice's inputs, Bob's measurement settings and Bob's possible outcomes, respectively. For any real coefficients $c_{bxy}$, the linear communication task has score
    $$
    W(p)=\sum_{b\in B}\sum_{x\in X}\sum_{y\in Y}c_{bxy}\,p(b\mid x,y).
    $$
    Fix an energy bound $0\leq\omega<1/2$. In the entanglement-assisted model, Alice encodes her input with a local unitary applied to her share of a finite-dimensional shared pure state and sends that system to Bob. Bob measures both subsystems. Each transmitted message has vacuum population at least $1-\omega$.
    
    For every such task, energy bound and entanglement-assisted unitary strategy, does there exist a quantum prepare-and-measure strategy without shared entanglement, with shared classical randomness allowed, satisfying the same per-input energy bound and achieving a score at least as high?

## Source or original work

    arXiv:2510.27473v1 (31 October 2025), §VI, p. 9, unitary encoding for general tasks.

## Definitions and assumptions

    In the unitary model choose dimensions $d_A,d_B\geq 1$, a unit vector $\Psi\in\mathbb{C}^{d_A}\otimes\mathbb{C}^{d_B}$, unitaries $U_x$ on Alice's subsystem and, for every $y$, a joint POVM $(M_{b\mid y})_{b\in B}$ with positive semidefinite effects summing to the identity. Put $\phi_x=(U_x\otimes I)\Psi$. Then
    $$
    p_U(b\mid x,y)=\langle\phi_x,M_{b\mid y}\phi_x\rangle,\qquad
    \sum_{j=0}^{d_B-1}|\phi_x(0,j)|^2\geq 1-\omega\quad(\forall x\in X).
    $$
    Here the vacuum is the basis vector $|0\rangle$ of Alice's transmitted system. The energy restriction is on the transmitted subsystem only.
    
    For the unassisted strategy, allow an arbitrary complex Hilbert space $H$ with a unit vacuum vector $v$, and a shared random index $\lambda$ with nonnegative weights $q_\lambda$ summing to one, independent of the inputs. For each $\lambda,x$ the mixed message is represented by an ensemble of unit vectors $\psi_{\lambda x k}\in H$ with nonnegative weights $r_{\lambda x k}$ summing to one over $k$. For each $\lambda,y$, Bob has bounded positive measurement effects $N_{\lambda y b}$ on $H$ with $\sum_b N_{\lambda y b}=I$. The probabilities and energy bound are
    $$
    p_{QC}(b\mid x,y)=\sum_\lambda q_\lambda\sum_k r_{\lambda x k}\,\langle\psi_{\lambda x k},N_{\lambda y b}\psi_{\lambda x k}\rangle,
    $$
    $$
    \sum_\lambda q_\lambda\sum_k r_{\lambda x k}|\langle v,\psi_{\lambda x k}\rangle|^2\geq 1-\omega\quad(\forall x\in X).
    $$
    The ensemble and shared randomness index sets may be arbitrary discrete sets with summable weights. The same energy bound is imposed after averaging over both distributions. The requested comparison is $W(p_U)\leq W(p_{QC})$.
