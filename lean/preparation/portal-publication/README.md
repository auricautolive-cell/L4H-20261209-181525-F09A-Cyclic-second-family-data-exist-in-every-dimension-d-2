# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cyclic second-family data exist in every dimension d ≥ 2

## Original statement

    Fix an integer $d\ge 2$ and index everything by $\mathbb Z_d$ (addition mod $d$). Let $Q^k$ ($k\in\mathbb Z_d$) be the real $d\times d$ matrix with $Q^k_{ij}=1$ if $j=i+k$ and $0$ otherwise. In $\mathbb C^d\otimes\mathbb C^d$ with basis $|i,j\rangle$ put $|\overline q_m\rangle=|m,m\rangle$, $|q_{ij}\rangle=\sum_k Q^k_{ij}|k,k\rangle$, $\mu_{ij}=j-i$, $S_{ij}=1$, $N_m=\#\{(i,j):\mu_{ij}=m\}$, $|t_m\rangle=d^{-1/2}\sum_i|i,i+m\rangle$ and $|s_m\rangle=d^{-1/2}\sum_i|i,m-i\rangle$. The partial transpose on the second factor is $(|i,j\rangle\langle k,\ell|)^{\Gamma_{B'}}=|i,\ell\rangle\langle k,j|$, extended linearly. Then: each $Q^k$ is orthogonal; $(\overline q_m)_m$, $(t_m)_m$ and $(s_m)_m$ are orthonormal families; $q_{ij}=S_{ij}\overline q_{\mu_{ij}}$ for all $i,j$; $N_m=d$ for all $m$; $S_{ij}^2=d/N_{\mu_{ij}}$; and $\big(\sum_m|s_m\rangle\langle s_m|\big)^{\Gamma_{B'}}=\sum_m|t_m\rangle\langle t_m|$. These are the defining conditions of the second family of Pál et al. (Eqs. (52), (57)–(60), (63), (64)), as listed in the note.

## Source or original work

    Mathesis: pal-toth-bene-vertesi-2021-second-family-all-dimensions, version 2.
    Original manuscript: https://github.com/mathesis-papers/10.5281-zenodo.23970199-resolving-the-all-dimension-second-family-claim-of-pal-et-al-section-v/blob/5b50e34b0f6757de89e70fb59e68b0b026098dc1/versions/v2/manuscript/note.tex
    Statement location: quote_1: bytes 3139..3251 sha256 41241cf320286d96fa410cbae36a10b79e0ad99ac9604d2bd1c3687950a3f939; quote_2: bytes 3266..3485 sha256 65e6b6f1a59662fefbb6e1ead5d5393671329e632bc314e269058ba353d208b7; quote_3: bytes 3706..3776 sha256 2974926bda8cc520870db8a2ec4a8390556284396630fe20ea8fc2dfa9ce58cc; quote_4: bytes 3034..3100 sha256 ae6a89f5da4c9232121d50af8d5469c45170cd7115575194150fbddd67752bd1
    Mathesis target: mathesis-papers/10.5281-zenodo.23970199-resolving-the-all-dimension-second-family-claim-of-pal-et-al-section-v/direct-818e7fd7db9e7256a229c145
    Source SHA-256: 42f6f0fa5a6ac9dfdb7b2cea268ffbc82829d6fd5a9f6231c949968822a3d5a2
    Target SHA-256: af103bc8aca4c9c9ba044743118031ec4e8a683f2592a4e90183771889e0a759
    Public package SHA-256: cd15d8ce82c87f8d49b3fa43db6c707fc2a32663f948230cec047775ca4754ce

## Definitions and assumptions

    definitions: All indices lie in $\mathbb Z_d$ (addition mod $d$). $Q^k$ ($k\in\mathbb Z_d$) is the real $d\times d$ matrix $Q^k_{ij}=1$ if $j=i+k$, else $0$. In $\mathbb C^d\otimes\mathbb C^d$ with basis $|i,j\rangle$: $|\overline q_m\rangle=|m,m\rangle$; $|q_{ij}\rangle=\sum_k Q^k_{ij}|k,k\rangle$ (proof of Theorem 1); $\mu_{ij}=j-i$; $S_{ij}=1$; $N_m=\#\{(i,j):\mu_{ij}=m\}$; $|t_m\rangle=d^{-1/2}\sum_i|i,i+m\rangle$; $|s_m\rangle=d^{-1/2}\sum_i|i,m-i\rangle$. Partial transpose on the second factor: $(|i,j\rangle\langle k,\ell|)^{\Gamma_{B'}}=|i,\ell\rangle\langle k,j|$, extended linearly. The 'defining conditions' Eqs. (52),(57)-(60),(63),(64) of Pál et al. are, as listed in the note's verification paragraph: orthogonal $Q^k$, orthonormal $\overline q_m$, factorization $q_{ij}=S_{ij}\overline q_{\mu_{ij}}$, the multiplicity equation $S_{ij}^2=d/N_{\mu_{ij}}$, $t_m$ as in Eq. (63), orthonormal shield vectors $s_m$, and the shield partial-transpose identity.
    
    domains: $d\in\mathbb N$, $d\geq2$; $i,j,k,m\in\mathbb Z_d$; vectors in $\mathbb C^{\mathbb Z_d\times\mathbb Z_d}$; $Q^k$ real matrices.
    
    quantifiers: For every $d\ge2$: (for all $k$) $(Q^k)^TQ^k=I$; the family $(\overline q_m)_m$ is orthonormal; for all $i,j$, $q_{ij}=S_{ij}\overline q_{\mu_{ij}}$; for all $m$, $N_m=d$; for all $i,j$, $S_{ij}^2=d/N_{\mu_{ij}}$; $(t_m)_m$ and $(s_m)_m$ are orthonormal; and $(\sum_m|s_m\rangle\langle s_m|)^{\Gamma_{B'}}=\sum_m|t_m\rangle\langle t_m|$.
    
    assumptions: Only $d\ge2$ an integer.
    
    boundaries: $d=2$ is included (then $s_m=t_m$ since $-i=i$ in $\mathbb Z_2$). $d=0,1$ are excluded.
    
    nonvacuity: The only hypothesis is $d\ge2$, satisfied e.g. by $d=3$; the conclusion is a nontrivial matrix identity (the note remarks that replacing $s_m$ by $t_m$ on the left is generally incorrect, so the identity is not tautological).
    
    prerequisites: The defining conditions Eqs. (51)-(64) of Pál et al. 2021; elementary facts about translations in $\mathbb Z_d$.
