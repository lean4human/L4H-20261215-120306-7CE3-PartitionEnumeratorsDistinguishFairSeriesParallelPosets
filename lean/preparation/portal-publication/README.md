# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do partition enumerators distinguish fair series-parallel posets?

## Original statement

    Let $(P,\omega)$ and $(Q,\eta)$ be any two fair series-parallel labeled posets. If their full partition enumerators satisfy $K_{(P,\omega)}(\mathbf{x})=K_{(Q,\eta)}(\mathbf{x})$, must there be a poset isomorphism from $P$ to $Q$ that preserves the strict or weak mark on each cover?

## Source or original work

    Jean-Christophe Aval, Karimatou Djenabou, and Peter R. W. McNamara, Quasisymmetric functions distinguishing trees, Algebraic Combinatorics, volume 6, issue 3, 2023, pages 595 through 614. Section Five, subsection One, journal page 611. The paragraph proposing fair series-parallel posets and asking whether the analogue of Theorem Four dot Four holds.

## Definitions and assumptions

    A labeled poset consists of a finite poset $P$ and a bijection $\omega:P\to\{1,\ldots,|P|\}$. A cover $u\lessdot_P v$ is strict when $\omega(u)>\omega(v)$ and weak otherwise.
    
    The fair series-parallel labeled posets form the smallest class, taken up to poset isomorphism preserving the cover marks, that contains the singleton and is closed under disjoint union, weak ordinal sum, and strict ordinal sum of any two members. Disjoint union retains the order and the cover marks inside each factor. An ordinal sum retains these data and puts every element of the first factor below every element of the second. Its new covers go from each maximal element of the first factor to each minimal element of the second. They are all weak in the weak sum and all strict in the strict sum.
    
    For a labeled poset $(P,\omega)$, let $f$ range over all maps $P\to\mathbb{Z}_{>0}$ that are nondecreasing along each cover and strictly increasing along each strict cover. The partition enumerator is
    $$K_{(P,\omega)}(\mathbf{x})=\sum_f\prod_{u\in P}x_{f(u)}.$$
    Equality of enumerators means equality of the coefficient of every monomial in the variables $x_1,x_2,\ldots$.
