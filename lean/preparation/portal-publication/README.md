# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the five-dimensional lattice series uniformly Hölder in the cutoff scale after subtracting its value at zero output?

## Original statement

    For $q\ge 0$, $n\in\mathbb{Z}^5$, and $\epsilon>0$, define the cutoff series
    
    $$
    \phi_\epsilon(q,n)=
    \sum_{(m_1,m_2)\in(\mathbb{Z}^5)^2}
    \mathcal{K}_\psi(q,n,m_1,m_2)
    \left|\zeta\bigl(\epsilon(m_1-m_2)\bigr)\right|^2
    \left|\zeta(\epsilon m_2)\right|^2.
    $$
    
    where the kernel is given by
    
    $$
    \begin{aligned}
    \mathcal{K}_\psi(q,n,m_1,m_2)
    &= |2\pi(n-m_1)|^2\,\psi(n-m_1,m_1)
    \int_0^q e^{-|2\pi(n-m_1)|^4(q-\alpha)} \\
    &\quad\cdot
    \left(\int_{[0,\alpha]^2}
    e^{-|2\pi(m_1-m_2)|^4(q+\alpha-2v_1)-|2\pi m_2|^4(q+\alpha-2v_2)}
    \,dv_1\,dv_2\right)d\alpha .
    \end{aligned}
    $$
    
    For $r\ge0$ and $u\in\mathbb{Z}^5$, set
    
    $$
    \Delta_\epsilon(r,u)=\phi_\epsilon(r,u)-\phi_\epsilon(r,0).
    $$
    
    For each scalar field $F\in\{\mathbb{R},\mathbb{C}\}$ and each fixed admissible cutoff $\zeta$, ask whether there are real constants $C\ge0$ and $\delta>0$ for which the following bound holds for every admissible mask $\psi$, every $r\ge0$, every $u\in\mathbb{Z}^5$, and all $\epsilon_1,\epsilon_2>0$.
    
    $$
    \left|\Delta_{\epsilon_2}(r,u)-\Delta_{\epsilon_1}(r,u)\right|
    \le C\,|\epsilon_2-\epsilon_1|^\delta.
    $$
    
    The constants may depend on the fixed cutoff $\zeta$. Use the same $\zeta$ and $\psi$ in both differences.
    
    Adapted from mathex’s MathOverflow question under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).

## Source or original work

    mathex, Bound of series, MathOverflow, 2026. Question 511715, second revision, final estimate after the definition of the zero-output difference.

## Definitions and assumptions

    The Euclidean norm and the two choices of scalar field specify the conventions used here.
    
    The cutoff is a smooth, compactly supported function $\zeta:\mathbb{R}^5\to F$ with $\zeta(0)=1$. Use the Euclidean norm for vectors, the absolute value for real scalars and the modulus for complex scalars.
    
    The mask is a function $\psi:(\mathbb{Z}^5)^2\to[0,1]$. For all $k_1,k_2\in\mathbb{Z}^5$, it satisfies
    
    $$
    \psi(k_1,k_2)\ne0
    \ \Longrightarrow\
    \frac{9}{64}|k_1|\le |k_2|\le \frac{64}{9}|k_1|.
    $$
