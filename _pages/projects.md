---
layout: projects
title: Projects
permalink: /projects/
math: true
description: This page first presents a selection of public coding projects, followed by my related research projects in quantum information theory and mathematical physics.
last_updated: July 2026


numerical_simulations:
  - url: "https://github.com/moebustim/numerics-learning-time-dependent-quantum-dynamics"
    preview_title: "Learning Time-Dep. Dynamics"
    preview_image: "/assets/images/time-dep-learning.png"
  - url: "https://github.com/MitTimM/learning_coulomb_potentials_in_continuous_space"
    preview_title: "Learning Fermionic Potentials in Space"
    preview_image: "/assets/images/fermi-learning.png"
  - url: "https://zenodo.org/records/16567053"
    preview_title: "Simulation of Long-Range Gibbs States"
    preview_image: "/assets/images/gibbs-simulation.png"
  - url: "https://github.com/moebustim/moebustim.github.io"
    preview_title: "Personal Website Theme"
    preview_image: "/assets/images/my-website.png"
  - url: "https://github.com/quantera-touqan/quantera-touqan.github.io"
    preview_title: "Host QuantEra TouQan Website"
    preview_image: "/assets/images/quntera-touqan-website.png"

papers:
  # Last updated: 26 July, 2026
  - title: "Robust Structure Learning of $k$-local Lindbladians"
    paper_type: preprint
    status: "Numerics coming soon"
    year: 2026
    authors:
      - name: "Tim Möbus"
        highlight: true
      - name: "Thiago Bergamaschi"
      - name: "Daniel Stilck França"
      - name: "Cambyse Rouzé"
    abstract: "We present an efficient protocol for learning an unknown $k$-local Lindblad generator on n qubits using only product-state preparations, short-time evolution, and single-qubit Pauli measurements, without prior knowledge of the interaction structure. For fixed k and bounded weighted interaction strength, the protocol estimates all Hamiltonian and dissipative Pauli--GKSL coefficients to entrywise accuracy $\\varepsilon$ with probability at least $1-\\delta$ using $\\widetilde{\\mathcal O}_k(\\varepsilon^{-2}n^{2k}\\log(1/\\delta))$ samples and polylogarithmically many evolution times. A semidefinite projection converts these estimates into a valid k-local Lindblad generator with diamond-norm error at most $\\varepsilon$ using $\\widetilde{\\mathcal O}_k(\\varepsilon^{-2}n^{4k}\\log(1/\\delta))$ samples and polynomial-time classical postprocessing. If a suitable set of influential coefficients is supplied and satisfies a stable sparsity condition, the dependence on n can improve from polynomial to logarithmic; in particular, exact supports of bounded intersection degree require only $\\widetilde{\\mathcal O}_k(\\varepsilon^{-2}\\log(n/\\delta))$ samples, with analogous reductions in system-size dependence for sufficiently decaying long-range interactions. We also provide a robust structure-learning procedure, extend the guarantees to model misspecification, and prove complementary sample-complexity lower bounds. To our knowledge, these are the first efficient learning guarantees for general k-local dissipative quantum dynamics under such limited experimental control. "
    links:
      - text: "arXiv:2606.23652"
        url: "https://arxiv.org/abs/2606.23652"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2606.23652"
  

  # Last updated: 3 December, 2025
  - title: "Instantaneous Sobolev Regularization for Dissipative Bosonic Dynamics"
    paper_type: preprint
    status: "V2 coming soon"
    year: 2025
    authors:
      - name: "Pablo Costa Rico"
      - name: "Paul Gondolf"
      - name: "Tim Möbus"
        highlight: true
    abstract: "We investigate quantum Markov semigroups on bosonic Fock space and identify a broad class of infinite-dimensional dissipative evolutions that exhibit instantaneous Sobolev-regularization. Motivated by stability problems in quantum computation, we show that for certain Lindblad operators that are polynomials of creation and annihilation operators, the resulting dynamics immediately transform any initial state into one with finite expectation in all powers of the number operator. A key application is in the bosonic cat code, where we obtain explicit estimates in the trace norm for the speed of convergence. These estimates sharpen existing perturbative bounds at both short and long times, offering new analytic tools for assessing stability and error suppression in bosonic quantum information processing. For example, we improve the strong exponential convergence of the (shifted)  -photon dissipation to its fixed point to the uniform topology. "
    links:
      - text: "arXiv:2512.04066"
        url: "https://arxiv.org/abs/2512.04066"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2512.04066"
    
  # Last updated: 9 October, 2025
  - title: "Learning and certification of local time-dependent quantum dynamics and noise"
    paper_type: preprint
    status: "Talk at TQC 2026, numerics coming soon"
    year: 2025
    authors:
      - name: "Daniel Stilck França"
      - name: "Tim Möbus"
        highlight: true
      - name: "Cambyse Rouzé"
      - name: "Albert H. Werner"
    abstract: "Hamiltonian learning protocols are essential tools to benchmark quantum computers and simulators. Yet rigorous methods for time-dependent Hamiltonians and Lindbladians remain scarce despite their wide use. We close this gap by learning the time-dependent evolution of a locally interacting $n$-qubit system on a graph of effective dimension $D$ using only preparation of product Pauli eigenstates, evolution under the time-dependent generator for given times, and measurements in product Pauli bases. We assume the time-dependent parameters are well approximated by functions in a known space of dimension m admitting stable interpolation, e.g. by polynomials. Our protocol outputs functions approximating these coefficients to accuracy $\\epsilon$ on an interval with success probability $1-\\delta$, requiring only $O\\big(\\epsilon^{-2}poly(m)\\log(n\\delta^{-1})\\big)$ samples and $poly(n,m)$ pre/postprocessing. Importantly, the scaling in m is polynomial, whereas naive extensions of previous methods scale exponentially. The method estimates time derivatives of observable expectations via interpolation, yielding well-conditioned linear systems for the generator's coefficients. The main difficulty in the time-dependent setting is to evaluate these coefficients at finite times while preserving a controlled link between derivatives and dynamical parameters. Our innovation is to combine Lieb-Robinson bounds, process shadows, and semidefinite programs to recover the coefficients efficiently at constant times. Along the way, we extend state-of-the-art Lieb-Robinson bounds on general graphs to time-dependent, dissipative dynamics, a contribution of independent interest. These results provide a scalable tool to verify state-preparation procedures (e.g. adiabatic protocols) and characterize time-dependent noise in quantum devices."
    links:
      - text: "arXiv:2510.08500"
        url: "https://arxiv.org/abs/2510.08500"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2510.08500"

  # Last updated: 9 October, 2025
  - title: "Learning Coulomb Potentials and Beyond with Free Fermions in Continuous Space"
    paper_type: preprint
    status: "Poster at QIP 2026, submitted to a journal"
    year: 2025
    authors:
      - name: "Andreas Bluhm"
      - name: "Marius Lemm"
      - name: "Tim Möbus"
        highlight: true
      - name: "Oliver Siebert"
    abstract: "The first-principles formulation of quantum mechanics relevant for quantum chemistry and trapped quantum gases involves particles in the continuous space $\\mathbb{R}^d$. We present a unified framework and modular algorithm for learning external potentials $V$ with free-fermion models in the continuum. Compared to the lattice-based approaches, the continuum presents new mathematical challenges: the state space is infinite-dimensional and the Hamiltonian contains the Laplacian, which is unbounded in the continuum and produces an unbounded speed of information propagation. We address these through novel optimization methods and information-propagation bounds in combination with a priori regularity assumptions on the external potential. The resulting algorithm provides a unified and robust approach to learn parametric interactions (e.g., Coulomb potentials or periodic potentials) and general smooth functions. Our results lay the foundation for a scalable and generalizable toolkit to learn   Hamiltonians in continuous space."
    links:
      - text: "arXiv:2510.08471"
        url: "https://arxiv.org/abs/2510.08471"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2510.08500"
      - text: "Numerics"
        url: "https://github.com/MitTimM/learning_coulomb_potentials_in_continuous_space"

  # Last updated: 8 September, 2025
  - title: "Stability of thermal equilibrium in long-range quantum systems"
    paper_type: published
    journal: Physical Review Research
    year: 2026
    authors:
      - name: "Tim Möbus"
        highlight: true
      - name: "Jorge Sánchez-Segovia"
      - name: "Álvaro M. Alhambra"
      - name: "Ángela Capel"
    abstract: "Experimental realizations of spin models are irremediably prone to errors, which can propagate through the system corrupting experimental signals. We study how such errors affect the measurement of local observables in systems with long-range interactions, where perturbations can spread more rapidly. Specifically, we focus on the stability of thermal equilibrium and investigate its relation to the correlation structure of the system, both analytically and numerically. As a main result, we prove that the stability of local expectation values follows from the decay of correlations on the Gibbs state and the Lieb-Robinson bound. We also provide numerical evidence that this stability extends to an even larger regime of interacting long-range systems. Our results support the robustness of analog simulation platforms for long-range models and provide further evidence that computing physical quantities of interest can be significantly easier than performing arbitrary quantum computations."
    links:
      - text: "DOI"
        url: "https://doi.org/10.1103/3wbz-lq3p"
      - text: "arXiv:2506.16451"
        url: "https://arxiv.org/abs/2506.16451"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2506.16451"
      - text: "Plots & data"
        url: "https://zenodo.org/records/16567053"

  # Last updated: 31 May, 2025
  - title: "Heisenberg-limited Hamiltonian learning continuous variable systems via engineered dissipation"
    paper_type: preprint
    status: "Talk at QIP 2026, submitted to a journal"
    year: 2025
    authors:
      - name: "Tim Möbus"
        highlight: true
      - name: "Andreas Bluhm"
      - name: "Tuvia Gefen"
      - name: "Yu Tong"
      - name: "Albert H. Werner"
      - name: "Cambyse Rouzé"
    abstract: "Discrete and continuous variables oftentimes require different treatments in many learning tasks. Identifying the Hamiltonian governing the evolution of a quantum system is a fundamental task in quantum learning theory. While previous works mostly focused on quantum spin systems, where quantum states can be seen as superpositions of discrete bit-strings, relatively little is known about Hamiltonian learning for continuous-variable quantum systems. In this work we focus on learning the Hamiltonian of a bosonic quantum system, a common type of continuous-variable quantum system. This learning task involves an infinite-dimensional Hilbert space and unbounded operators, making mathematically rigorous treatments challenging. We introduce an analytic framework to study the effects of strong dissipation in such systems, enabling a rigorous analysis of cat qubit stabilization via engineered dissipation. This framework also supports the development of Heisenberg-limited algorithms for learning general bosonic Hamiltonians with higher-order terms of the creation and annihilation operators. Notably, our scheme requires a total Hamiltonian evolution time that scales only logarithmically with the number of modes and inversely with the precision of the reconstructed coefficients. On a theoretical level, we derive a new quantitative adiabatic approximation estimate for general Lindbladian evolutions with unbounded generators. Finally, we discuss possible experimental implementations."
    links:
      - text: "arXiv:2506.00606"
        url: "https://arxiv.org/abs/2506.00606"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2506.00606"

# Last updated: 25 February 2022
  - title: "Limits of Approximation of Quantum Markov Semigroups in Infinite-Dimensional Systems"
    paper_type: published
    journal: "Dissertation at TUM CIT"
    year: 2022
    authors:
      - name: "Tim Möbus"
        highlight: true
    abstract: "This thesis explores the quantum Zeno effect and the Lie-Trotter product formula on infinite-dimensional quantum mechanical systems, for which optimal and explicit error bounds are proven. Furthermore, we establish sufficient conditions under which a bosonic initial value problem defines a unique quantum time evolution and possesses specific properties, which allows us to derive error bounds for the aforementioned product formula as well as the stability of fixed points. These results find applications in the bosonic cat code and the simulation of local time evolutions."
    links:
      - text: "mediaTUM"
        url: "https://mediatum.ub.tum.de/node?id=1764923"
      - text: "PDF"
        url: "https://mediatum.ub.tum.de/doc/1764923/1764923.pdf" 

  # Last updated: 26 July, 2026
  - title: "Multi-product Zeno effect achieving higher order convergence rates"
    paper_type: published
    journal: "Quantum"
    year: 2026
    authors:
      - name: "Tim Möbus"
        highlight: true
    abstract: "The quantum Zeno effect is a fundamental mechanism for implementing the effective dynamics of projected Hamiltonian and Lindbladian systems. It approximates the target projected evolution by interleaving Hamiltonian or Lindblad dynamics with quantum operations associated with the desired subspace. In contrast to the related Trotter product formula, the best-known convergence rate of the quantum Zeno effect is typically limited to order $1/n$. In this work, we improve this convergence rate by employing a multi-product formula, thereby achieving arbitrarily high-order convergence of the form $1/n^{K+1}$. This yields an improved approximation scheme for Zeno-like expectation values via an efficient post-processing method. The approach combines a modified Chernoff lemma, an adapted Dunford-Segal approximation, holomorphic functional calculus, and Chebyshev interpolation. We illustrate the method with the bosonic cat code and also consider the broader class of systems governed by the Bang-Bang decoupling method."
    links:
      - text: "arXiv:2410.16260"
        url: "https://arxiv.org/abs/2410.16260"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2410.16260"

# Last updated: 04 December, 2024
  - title: "Energy preserving evolutions over Bosonic systems"
    paper_type: published
    journal: "Quantum"
    year: 2024
    authors:
      - name: "Paul Gondolf"
      - name: "Tim Möbus"
        highlight: true
      - name: "Cambyse Rouzé"
    abstract: "The exponential convergence to invariant subspaces of quantum Markov semigroups plays a crucial role in quantum information theory. In this paper, we investigate perturbations of quantum dynamical semigroups operating on continuous variable (CV) systems that admit an invariant subspace. To establish this analysis on mathematically sound foundations, we first prove a generation theorem for quantum Markov semigroups on CV systems under physically motivated assumptions about the generator structure."
    links:
      - text: "DOI"
        url: "https://doi.org/10.22331/q-2024-12-04-1551"
      - text: "arXiv:2307.13801"
        url: "https://arxiv.org/abs/2307.13801"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2307.13801.pdf"

 # Last updated: 19 November 2024
  - title: "Unified framework for continuity of sandwiched Rényi divergences"
    paper_type: published
    journal: "Annales Henri Poincaré"
    year: 2024
    authors:
      - name: "Andreas Bluhm"
      - name: "Ángela Capel"
      - name: "Paul Gondolf"
      - name: "Tim Möbus"
        highlight: true
    abstract: "In this work, we prove uniform continuity bounds for entropic quantities related to the sandwiched Rényi divergences such as the sandwiched Rényi conditional entropy. We follow three different approaches: The first one exploits the sub-/superadditivity and joint concavity/convexity of the exponential of the divergence while the second uses norm-like properties of a power of the exponential inspired by norms on interpolation spaces. The third approach mixes the former two to achiev favourable scaling in all parameter regimes."
    links:
      - text: "DOI"
        url: "https://doi.org/10.1007/s00023-024-01519-x"
      - text: "arXiv:2308.12425"
        url: "https://arxiv.org/abs/2308.12425"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2308.12425.pdf"

# Last updated: 25 July, 2024
  - title: "On Strong Bounds for Trotter and Zeno Product Formulas with Bosonic Applications"
    paper_type: published
    journal: "Quantum"
    year: 2024
    authors:
      - name: "Tim Möbus"
        highlight: true
    abstract: "The Trotter product formula and the quantum Zeno effect are both indispensable tools for constructing time-evolutions using experimentally feasible building blocks. In this work, we discuss assumptions under which quantitative bounds can be proven in the strong operator topology on Banach spaces and provide natural bosonic examples. Specially, we assume the existence of a continuously embedded Banach space, which relatively bounds the involved generators and creates an invariant subspace of the limiting semigroup with a stable restriction. The slightly stronger assumption of admissible subspaces is well-recognized in the realm of hyperbolic evolution systems (time-dependent semigroups), to which the results are extended. By assuming access to a hierarchy of continuously embedded Banach spaces, Suzuki-higher-order bounds can be demonstrated. In bosonic applications, these embedded Banach spaces naturally arise through the number operator, leading to a diverse set of examples encompassing notable instances such as the Ornstein-Uhlenbeck semigroup and multi-photon driven dissipation used in bosonic error correction."
    links:
      - text: "DOI"
        url: "https://doi.org/10.22331/q-2024-07-25-1424"
      - text: "arXiv:2404.01422"
        url: "https://arxiv.org/abs/2404.01422"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2404.01422" 

  # Last updated: 27 Jul, 2023
  - title: "Dissipation-enabled bosonic Hamiltonian learning via new information-propagation bounds"
    paper_type: preprint
    status: "Generalization coming soon"
    year: 2023
    authors:
      - name: "Tim Möbus"
        highlight: true
      - name: "Andreas Bluhm"
      - name: "Matthias C. Caro"
      - name: "Albert H. Werner"
      - name: "Cambyse Rouzé"
    abstract: "Reliable quantum technology requires knowledge of the dynamics governing the underlying system. This problem of characterizing and benchmarking quantum devices or experiments in continuous time is referred to as the Hamiltonian learning problem. In contrast to multi-qubit systems, learning guarantees for the dynamics of bosonic systems have hitherto remained mostly unexplored. For  -mode Hamiltonians given as polynomials in annihilation and creation operators with modes arranged on a lattice, we establish a simple moment criterion in terms of the particle number operator which ensures that learning strategies from the finite-dimensional setting extend to the bosonic setting, requiring only coherent states and heterodyne detection on the experimental side. We then propose an enhanced procedure based on added dissipation that even works if the Hamiltonian time evolution violates this moment criterion: With high success probability it learns all coefficients of the Hamiltonian to accuracy $\\varepsilon$ using a total evolution time of $\\mathcal{O}(\\varepsilon^{-2}\\log(m)$. Our protocol involves the experimentally reachable resources of projected coherent state preparation, dissipative regularization akin to recent quantum error correction schemes involving cat qubits stabilized by a nonlinear multi-photon driven dissipation process, and heterodyne measurements. As a crucial step in our analysis, we establish our moment criterion and a new Lieb-Robinson type bound for the evolution generated by an arbitrary bosonic Hamiltonian of bounded degree in the annihilation and creation operators combined with photon-driven dissipation. Our work demonstrates that a broad class of bosonic Hamiltonians can be efficiently learned from simple quantum experiments, and our bosonic Lieb-Robinson bound may independently serve as a versatile tool for studying evolutions on continuous variable systems."
    links:
      - text: "arXiv:2307.15026"
        url: "https://arxiv.org/abs/2307.15026"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2307.15026"

# Last updated: 26 October 2022
  - title: "Optimal convergence rate in the quantum Zeno effect for open quantum systems in infinite dimensions"
    paper_type: published
    journal: "Annales Henri Poincaré"
    year: 2022
    authors:
      - name: "Tim Möbus"
        highlight: true
      - name: "Cambyse Rouzé"
    abstract: "In open quantum systems, the quantum Zeno effect consists in frequent applications of a given quantum operation, e.g.~a measurement, used to restrict the time evolution (due e.g.~to decoherence) to states that are invariant under the quantum operation. In an abstract setting, the Zeno sequence is an alternating concatenation of a contraction operator (quantum operation) and a C_0-contraction semigroup (time evolution) on a Banach space. In this paper, we prove the optimal convergence rate of order $\\tfrac{1}{n}$ of the Zeno sequence by proving explicit error bounds. For that, we derive a new Chernoff-type $\\sqrt{n}$-Lemma, which we believe to be of independent interest. Moreover, we generalize the convergence result for the Zeno effect in two directions: We weaken the assumptions on the generator, inducing the Zeno dynamics generated by an unbounded generator and we improve the convergence to the uniform topology. Finally, we provide a large class of examples arising from our assumptions."
    links:
      - text: "DOI"
        url: "https://doi.org/10.1007/s00023-022-01241-6"
      - text: "arXiv:2111.13911"
        url: "https://arxiv.org/abs/2111.13911"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2111.13911" 

# Last updated: 26 October 2022
  - title: "Quantum Zeno effect generalized"
    paper_type: published
    journal: "Journal of Mathematical Physics"
    year: 2019
    authors:
      - name: "Tim Möbus"
        highlight: true
      - name: "Michael M. Wolf"
    abstract: "The quantum Zeno effect, in its original form, uses frequent projective measurements to freeze the evolution of a quantum system that is initially governed by a fixed Hamiltonian. We generalize this effect simultaneously in three directions by allowing open system dynamics, time-dependent evolution equations and general quantum operations in place of projective measurements. More precisely, we study Markovian master equations with bounded generators whose time dependence is Lipschitz continuous. Under a spectral gap condition on the quantum operation, we show how frequent measurements again freeze the evolution outside an invariant subspace. Inside this space the evolution is described by a modified master equation. "
    links:
      - text: "DOI"
        url: "https://doi.org/10.1063/1.509091"
      - text: "arXiv:1901.09393"
        url: "https://arxiv.org/abs/1901.09393"
      - text: "PDF"
        url: "https://arxiv.org/pdf/1901.09393" 
---
