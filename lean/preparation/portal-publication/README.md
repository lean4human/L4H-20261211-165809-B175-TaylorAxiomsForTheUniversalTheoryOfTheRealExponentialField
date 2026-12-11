# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do the Taylor axioms imply the universal theory of the real exponential field?

## Original statement

    Does every model of $\mathsf{T}_2$ satisfy every universal sentence true in the real exponential field $\mathbb{R}_{\exp}=(\mathbb{R},+,-,\cdot,0,1,\le,\exp_{\mathbb{R}})$, where $\exp_{\mathbb{R}}(x)=e^x$? Equivalently, does
    $$
    \mathsf{T}_2\vdash\mathrm{Th}_{\forall}(\mathbb{R}_{\exp})
    $$
    hold? A universal sentence has the form $\forall x_1\cdots\forall x_m\,\varphi$ for any finite $m\ge 0$, with $\varphi$ quantifier-free and all its free variables among $x_1,\ldots,x_m$. Its terms allow arbitrary arguments and nesting of the exponential symbol.

## Source or original work

    Konstantin Kovalyov, first version of the 2026 arXiv preprint, Section Five, Question Five dot Three.

## Definitions and assumptions

    Use the first-order language $\mathcal{L}_{\mathrm{OR}}(\exp)=\{+,-,\cdot,0,1,\le,\exp\}$, with unary negation, a unary exponential symbol, and logical equality. An exponential field is an ordered field $F$ with a function $f:F\to F$ interpreting $\exp$ and satisfying
    $$
    \begin{aligned}
    &\forall t\in F,\quad 0<f(t),\\
    &\forall s,t\in F,\quad f(s+t)=f(s)f(t),\\
    &\forall s,t\in F,\quad s<t\Longrightarrow f(s)<f(t),\\
    &\forall t\in F,\quad 0<t\Longrightarrow\exists s\in F,\ t=f(s).
    \end{aligned}
    $$
    The theory $\mathsf{T}_2$ consists of these exponential-field axioms together with the following scheme. For every odd positive integer $n$ and every $t\in F$,
    $$
    f(t)\ge E_n(t),\qquad E_n(t)=\sum_{k=0}^{n}\frac{t^k}{k!}.
    $$
