# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Graffeo–Gubbiotti’s Cremona factorization of the quadratic Nambu Kahan–Hirota–Kimura map for positive-definite pairs with simple pencil spectrum

## Original statement

    For each pair $A,B$ and step size $h$ satisfying the stated hypotheses, consider the
    three-dimensional Nambu system $\dot x=\nabla H_1(x)\times\nabla H_2(x)$ with
    $H_1(x)=x^{\mathsf T}Ax$ and $H_2(x)=x^{\mathsf T}Bx$.
    
    For $X=(x_0,x_1,x_2,w)\in\mathbb{C}^4$, put $x=(x_0,x_1,x_2)^{\mathsf T}$ and define
    the linear map $L_x\colon\mathbb{C}^3\to\mathbb{C}^3$ by
    $L_x(v)=(Ax)\times(Bv)+(Av)\times(Bx)$, extending the real matrices to $\mathbb{C}$.
    Put $K(X)=wI_3-2hL_x$. The homogeneous Kahan–Hirota–Kimura lift is
    $F_{A,B,h}(X)=(\operatorname{adj}(K(X))x,\det K(X))$.
    The cubic lift of the standard Cremona transformation is
    $$
    C(x_0,x_1,x_2,w)=(x_1x_2w,\ x_0x_2w,\ x_0x_1w,\ x_0x_1x_2).
    $$
    
    Prove that there exist invertible complex $4\times4$ matrices $L_1,L_2$ such that
    $$
    F_{A,B,h}(X)=L_2 C(L_1X)\qquad\text{for every }X\in\mathbb{C}^4.
    $$

## Source or original work

    Michele Graffeo and Giorgio Gubbiotti, Growth and Integrability of Some Birational Maps in Dimension Three, arXiv:2301.09129v2 (2023). Journal DOI 10.1007/s00023-023-01339-5. §7.1, Remark 7.7, printed pp. 35–37, especially pp. 35–36 at (7.13)–(7.16). The factorization clause asks for an analogue of Lemma 2.6.

## Definitions and assumptions

    The matrices $A,B\in\mathbb{R}^{3\times3}$ are symmetric positive definite, and the step size $h$ is real and positive. Assume $\operatorname{rank}(B-tA)\ge 2$ for every $t\in\mathbb{R}$.
