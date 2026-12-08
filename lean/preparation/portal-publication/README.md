# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pairwise nonorthogonality conjecture for orthocross minimal informationally complete measurements

## Original statement

    For every positive integer $d$ and every ordered orthonormal basis of $\mathbb{C}^d$, any two effects $E_\alpha$ and $E_\beta$ with $\alpha\ne\beta$ in the resulting orthocross minimal informationally complete measurement (MIC) satisfy
    
    $$
    G_{\alpha\beta}=\operatorname{tr}(E_\alpha E_\beta)\ne 0.
    $$

## Source or original work

    John B. DeBrota, Christopher A. Fuchs, and Blake C. Stacey, “The Varieties of Minimal Tomographically Complete Measurements”, arXiv:1812.08762v5 (2020). §3.2, Conjecture 2, second clause, p. 9. The Gram entries are defined in §1, equation (2), p. 2. The orthocross construction is given in §3.2, equations (30)–(35), pp. 8–9.

## Definitions and assumptions

    Fix a positive integer $d$ and an ordered orthonormal basis $(u_j)_{j=1}^d$ of $\mathbb{C}^d$. Take the $d^2$ rank-one orthogonal projectors $\Pi_\alpha$ onto the vectors
    
    $$
    u_j,\qquad \frac{u_j+u_k}{\sqrt{2}},\qquad \frac{u_j+i u_k}{\sqrt{2}}\quad (j<k).
    $$
    
    Use each basis vector once and take both cross vectors for every pair $j<k$, where $i^2=-1$. The orthocross effects are given by
    
    $$
    \Omega=\sum_{\alpha=1}^{d^2}\Pi_\alpha,\qquad E_\alpha=\Omega^{-1/2}\Pi_\alpha\Omega^{-1/2}.
    $$
    
    The projectors onto the basis vectors sum to the identity, so $\Omega$ is positive definite and $\Omega^{-1/2}$ denotes its positive inverse square root. Orthogonality of effects is with respect to the Hilbert–Schmidt inner product.
