# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Linear specializations of Rédei–Berge functions for arbitrary relations

## Original statement

    For each positive integer \(n\), write \([n]=\{1,\ldots,n\}\) and \([0]=\varnothing\). In the real vector space \(\mathrm{QSym}_n\) of homogeneous quasisymmetric functions of degree \(n\), Gessel's fundamental basis element \(F_{n,S}\), for \(S\subseteq[n-1]\), is the sum of \(x_{i_1}\cdots x_{i_n}\) over all positive indices \(i_1\le\cdots\le i_n\) with \(i_j<i_{j+1}\) for each \(j\in S\).
    
    For a relation \(R\subseteq[n]\times[n]\) and a permutation \(\sigma\in\mathfrak S_n\), define
    \[
    \operatorname{Des}_R(\sigma)=\{j\in[n-1]:(\sigma_j,\sigma_{j+1})\in R\},
    \qquad
    U_R=\sum_{\sigma\in\mathfrak S_n}F_{n,\operatorname{Des}_R(\sigma)}.
    \]
    
    Classify the families of real-linear maps \(L_n\colon\mathrm{QSym}_n\to\mathbb R[t]\) specified by weights \(L_n(F_{n,S})=w_{n,S}(t)\) of degree at most \(n\), with \(L_1(F_{1,\varnothing})=t\), such that for every \(n\ge1\) and every relation \(R\subseteq[n]\times[n]\) the image
    \[
    L_n(U_R)=\sum_{\sigma\in\mathfrak S_n}w_{n,\operatorname{Des}_R(\sigma)}(t)
    \]
    is zero or has nonnegative coefficients and only real zeros.
    
    The Lean formulation asks for a classification by polynomial sign conditions. For each degree, give a finite disjunction of finite conjunctions of weak or strict sign inequalities on rational polynomials in the real coefficients of the weights. The conditions must hold exactly for the admissible choices of weights, including the degree-one normalization.

## Source or original work

    Per Alexandersson and Leonardo Saud Maia Leite, Sink Polynomials of Line Graphs and Weighted Matching Polynomials, arXiv:2610.41502v1, 30 October 2026. Section 6.4, Question 6.7, the classification for Rédei–Berge functions of arbitrary relations, printed page 29. See Sections 6.1 and 6.3 for the definitions on printed pages 25 and 27.

## Definitions and assumptions

    The relation may include loops and need not satisfy any order axioms. A zero weight is allowed, and the degree bound includes all coefficients from exponent zero through \(n\). The maps in different degrees are specified independently, with the normalization in degree one. A nonzero constant polynomial has no zeros.
