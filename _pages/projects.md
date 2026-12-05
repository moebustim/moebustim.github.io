---
layout: projects
title: Research
permalink: /projects/
math: true
description: Research software, publications, and preprints in quantum information theory and mathematical physics.
last_updated: December 2026


numerical_simulations:
  - url: "https://github.com/moebustim/numerics-learning-time-dependent-quantum-dynamics"
    zenodo_url: "https://doi.org/10.5281/zenodo.22705027"
    preview_title: "Learning Time-Dependent Dynamics"
    preview_image: "/assets/images/time-dep-learning.png"
  - url: "https://github.com/MitTimM/learning_coulomb_potentials_in_continuous_space"
    zenodo_url: "https://doi.org/10.5281/zenodo.19203627"
    preview_title: "Learning Fermionic Potentials in Space"
    preview_image: "/assets/images/fermi-learning.png"
  - url: "https://zenodo.org/records/16567053"
    preview_title: "Simulation of Long-Range Gibbs States"
    preview_image: "/assets/images/gibbs-simulation.png"

website_projects:
  - url: "https://github.com/moebustim/moebustim.github.io"
    preview_title: "Personal Website Theme"
    preview_image: "/assets/images/my-website.png"
  - url: "https://github.com/quantera-touqan/quantera-touqan.github.io"
    preview_title: "QuantEra TouQan Website"
    preview_image: "/assets/images/quntera-touqan-website.png"

papers:
  # Sort by original submission for preprints and publication/issue date for published work.
  # Month-only issue dates use day 01 for sorting.
  - title: "Local ground-state stability under distant perturbations and weak errors in long-range quantum systems"
    id: local-ground-state-stability
    sort_date: "2026-12-03"
    paper_type: preprint
    year: 2026
    authors:
      - name: "Ángela Capel"
      - name: "Tim Möbus"
        highlight: true
      - name: "Kai Schmidt-Brauns"
    abstract: "We study how local ground-state measurements respond to distant perturbations and weak errors acting throughout a quantum spin system. For frustration-free Hamiltonians with sufficiently fast power-law decay, we prove polynomial stability under quantitative invertibility, local energy control and boundary control. For positive interactions sharing a product ground state with a uniform on-site excitation gap, we obtain bounds independent of the strength and support size of strictly supported distant perturbations. These bounds hold for decay exponent $\\alpha>2D$ in dimension $D$, at arbitrary fixed background coupling, and extend to finite-depth local unitary circuit images. If the total pair coupling per site is uniformly smaller than the on-site gap in the product representation, we obtain improved distance and error exponents, including linear dependence on the weak-error strength. Matching examples show that these exponents are optimal within this class. All bounds are uniform in volume and also apply to states whose energy is close to the perturbed ground-state energy. Neither a perturbed spectral gap nor a gapped interpolation is required. Applications include polarized long-range ferromagnets and entangled cluster ground states."
    links:
      - text: "arXiv:2612.06286"
        url: "https://arxiv.org/abs/2612.06286"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2612.06286"

  - title: "Dissipation-Enabled Operator-Norm Locality Bounds for Bose-Hubbard Hamiltonians"
    id: bose-hubbard-locality
    sort_date: "2026-10-01"
    paper_type: preprint
    year: 2026
    authors:
      - name: "Marius Lemm"
      - name: "Tim Möbus"
        highlight: true
    abstract: "Closed bosonic lattice systems do not generally admit operator norm Lieb-Robinson bounds uniformly in the initial state. The reason is that the information propagation velocity can grow with the local boson occupancy, which can be macroscopically large. Here, we show that local dissipation restores an operator-norm Lieb-Robinson bound. We consider the dissipative Bose-Hubbard model described by a Lindbladian operator with on-site $\\ell$-photon loss, $\\ell>2$. For our main result, we establish an almost-ballistic Lieb-Robinson bound. Dissipation rapidly depletes highly occupied sites, thus regularizing the state on the Sobolev-type scale of local particle moments. The resulting moment bounds diverge as time approaches zero but remain integrable near zero at sufficiently low orders, which is crucial for our argument. We extend these ideas to treat cat-code dissipation and, for initial states in the code space, we prove a local adiabatic approximation uniform in the total volume. Further consequences include local channel approximation, a thermodynamic limit, and efficient hybrid bosonic-qubit simulation. The point is that these applications are now available uniformly in the input state, as for quantum spin systems, but in contrast to closed Bose-Hubbard systems."
    links:
      - text: "arXiv:2610.01669"
        url: "https://arxiv.org/abs/2610.01669"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2610.01669"

  - title: "Learning Local Fermionic Lindbladians under Parity Superselection"
    id: fermionic-lindbladians
    sort_date: "2026-09-30"
    paper_type: preprint
    year: 2026
    authors:
      - name: "Tim Möbus"
        highlight: true
      - name: "Daniel Stilck França"
      - name: "Cambyse Rouzé"
    abstract: "Parity superselection forbids direct measurement of odd Majorana observables. We learn time-independent, parity-covariant, $k$-mode-local Lindbladians on $m$ modes using even preparations and measurements with uninterrupted short-time evolution. Internal markers turn odd probes into even observables, and pair measurements among three separated markers calibrate their dynamical contributions. Signed Fierz inversion recovers canonical coefficients, while semidefinite fitting yields a valid generator. For finite-range models on known bounded-degree graphs with suitable marker access and a supplied weighted-strength bound $\\bar\\alpha$, entrywise error $\\varepsilon$ is achieved using $\\widetilde{\\mathcal{O}}(\\bar\\alpha^2\\varepsilon^{-2}\\log(m/\\delta))$ samples, without external modes or known nonzero coefficient locations. Recovery to diamond-norm error $\\varepsilon$ costs an additional factor $m^2$, matching lower bounds for short-time experiments on fresh systems up to logarithmic and fixed geometric factors. Without a supplied graph, one idle ancillary mode per system mode and potentially nonlocal pair operations give total absolute coefficient error at most $\\varepsilon$ per mode using $\\widetilde{\\mathcal{O}}_k(\\bar\\alpha^2\\mathsf d^2m^{\\lfloor k/2\\rfloor}\\varepsilon^{-2}\\log(m/\\delta))$ samples, under a supplied approximate coefficient-degree bound $\\mathsf d$ and controlled weak-coefficient tails. All guarantees hold with probability at least $1-\\delta$. For geometric models, fixed-support even observables can be predicted with logarithmic system-size sample complexity at fixed time and accuracy. We also give finite-volume and exponential-tail extensions."
    links:
      - text: "arXiv:2610.00448"
        url: "https://arxiv.org/abs/2610.00448"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2610.00448"

  - title: "Robust Structure Learning of $k$-local Lindbladians"
    id: robust-lindbladians
    sort_date: "2026-06-22"
    paper_type: preprint
    year: 2026
    authors:
      - name: "Tim Möbus"
        highlight: true
      - name: "Thiago Bergamaschi"
      - name: "Daniel Stilck França"
      - name: "Cambyse Rouzé"
    abstract: "We present an efficient protocol for learning an unknown $k$-local Lindblad generator on $n$ qubits using only product-state preparations, short-time evolution, and single-qubit Pauli measurements, without prior knowledge of the interaction structure. For fixed $k$ and a supplied weighted interaction-strength bound $\\bar\\alpha$, the protocol estimates all Hamiltonian and dissipative Pauli--GKSL coefficients with total coefficient error at each site at most $\\varepsilon$ with probability at least $1-\\delta$ using $\\widetilde{\\mathcal O}_k(\\bar\\alpha^2n^{2k-2}\\varepsilon^{-2}\\log(n/\\delta))$ samples and polylogarithmically many distinct evolution times. This guarantee requires no degree, sparsity, or tail promise. A convex optimization converts these estimates into a valid $k$-local Lindblad generator with diamond-norm error at most $\\varepsilon$ using $\\widetilde{\\mathcal O}_k(\\bar\\alpha^2n^{2k}\\varepsilon^{-2}\\log(n/\\delta))$ samples and polynomial-time classical postprocessing. With a supplied local effective-sparsity bound $r$ and a sufficiently small sitewise subthreshold tail $\\mathcal O_k(\\varepsilon)$, coefficient recovery requires only $\\widetilde{\\mathcal O}_k(\\bar\\alpha^2r^2\\varepsilon^{-2}\\log(n/\\delta))$ samples, without a supplied threshold or coefficient locations and without a coefficient-gap assumption. In particular, exactly sparse bounded-degree models have logarithmic sample dependence on $n$. We also provide guard-band support recovery and complementary supplied-candidate guarantees, extend the guarantees to model misspecification, and prove complementary sample-complexity lower bounds."
    links:
      - text: "arXiv:2606.23652"
        url: "https://arxiv.org/abs/2606.23652"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2606.23652"

  - title: "Instantaneous Sobolev Regularization for Dissipative Bosonic Dynamics"
    id: sobolev-regularization
    sort_date: "2025-12-03"
    paper_type: preprint
    status: "Submitted to a journal"
    year: 2025
    authors:
      - name: "Pablo Costa Rico"
      - name: "Paul Gondolf"
      - name: "Tim Möbus"
        highlight: true
    abstract: "We investigate quantum Markov semigroups on bosonic Fock space and identify a broad class of infinite-dimensional dissipative evolutions that exhibit instantaneous Sobolev regularization. Motivated by stability problems in quantum computation, we show that for certain Lindblad operators that are polynomials of creation and annihilation operators, the resulting dynamics immediately transform any initial state into one with finite expectation in all powers of the number operator. A key application is in the bosonic cat code, where we obtain explicit estimates in the trace norm for the speed of convergence. These estimates sharpen existing perturbative bounds at both short and long times, offering new analytic tools for assessing stability and error suppression in bosonic quantum information processing. For example, we improve the strong exponential convergence of the (shifted) $2$-photon dissipation to its asymptotic channel to the uniform topology. For multi-mode systems, a generation theorem in concentrated single-sandwich norms supplies the domain properties required for the regularization argument."
    links:
      - text: "arXiv:2512.04066"
        url: "https://arxiv.org/abs/2512.04066"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2512.04066"

  - title: "Learning and certification of local time-dependent quantum dynamics and noise"
    id: time-dependent-dynamics
    sort_date: "2025-10-09"
    paper_type: preprint
    status: "Talk at TQC 2026, Submitted to a journal"
    year: 2025
    authors:
      - name: "Daniel Stilck França"
      - name: "Cambyse Rouzé"
      - name: "Albert H. Werner"
      - name: "Tim Möbus"
        highlight: true
    abstract: "Hamiltonian learning protocols are becoming valuable tools for benchmarking and verifying quantum computers and simulators, yet few rigorous protocols address explicitly time-dependent dynamics. We give a scalable protocol for learning the time-dependent coefficients of a locally interacting $n$-qubit system on a graph $\\mathsf{G}$ of effective dimension $D$. The unknown generator contains geometrically local Hamiltonian terms and weak onsite Pauli-dephasing terms with time-dependent, nonnegative rates. Its coefficient functions and their derivatives admit a certified simultaneous $C^1$ approximation in a known finite-dimensional function class that supports stable interpolation. The only experimental primitives are preparation of product Pauli eigenstates, evolution for chosen times, and product-Pauli measurements. Under an explicit weak-dissipation condition, the Lieb--Robinson estimates proved here, and a certified effective approximation/interpolation degree $m_{\\rm eff}$, the protocol reconstructs every coefficient uniformly on a constant interval with error $\\epsilon$ and success probability $1-\\delta$ using $\\widetilde{\\mathcal{O}}\\!\\left(\\epsilon^{-2}\\operatorname{poly}(m_{\\rm eff})\\log(n\\delta^{-1})\\right)$ samples and polynomial classical processing. The method estimates derivatives of finite-time channel overlaps by stable interpolation, uses process shadows to learn the required local transfer matrices, and constructs sparse diagonally dominant systems through localized semidefinite programs."
    links:
      - text: "arXiv:2510.08500"
        url: "https://arxiv.org/abs/2510.08500"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2510.08500"
      - text: "Code"
        url: "https://github.com/moebustim/numerics-learning-time-dependent-quantum-dynamics"

  - title: "Learning Coulomb Potentials and Beyond with Free Fermions in Continuous Space"
    id: coulomb-potentials
    sort_date: "2025-10-09"
    paper_type: preprint
    status: "Poster at QIP 2026, submitted to a journal"
    year: 2025
    authors:
      - name: "Andreas Bluhm"
      - name: "Marius Lemm"
      - name: "Tim Möbus"
        highlight: true
      - name: "Oliver Siebert"
    abstract: "The first-principles formulation of quantum mechanics relevant for quantum chemistry and trapped quantum gases involves particles in the continuous space $\\mathbb{R}^d$. We present a unified framework and modular algorithm for learning external potentials $V$ with free-fermion models in the continuum. Compared to the lattice-based approaches, the continuum presents new mathematical challenges: the state space is infinite-dimensional and the Hamiltonian contains the Laplacian, which is unbounded in the continuum and produces an unbounded speed of information propagation. We address these through novel optimization methods and information-propagation bounds in combination with a priori regularity assumptions on the external potential. The resulting algorithm provides a unified and robust approach to learn parametric interactions (e.g., Coulomb potentials or periodic potentials) and general smooth functions. Our results lay the foundation for a scalable and generalizable toolkit to learn Hamiltonians in continuous space."
    links:
      - text: "arXiv:2510.08471"
        url: "https://arxiv.org/abs/2510.08471"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2510.08471"
      - text: "Numerics"
        url: "https://github.com/MitTimM/learning_coulomb_potentials_in_continuous_space"

  - title: "Stability of thermal equilibrium in long-range quantum systems"
    id: thermal-stability
    sort_date: "2026-02-23"
    paper_type: published
    journal: "Physical Review Research 8, 013198 (2026)"
    year: 2026
    authors:
      - name: "Tim Möbus"
        highlight: true
      - name: "Jorge Sánchez-Segovia"
      - name: "Álvaro M. Alhambra"
      - name: "Ángela Capel"
    abstract: "Experimental realizations of spin models are irremediably prone to errors, which can propagate through the system corrupting experimental signals. We study how such errors affect the measurement of local observables in systems with long-range interactions, where perturbations can spread more rapidly. Specifically, we focus on the stability of thermal equilibrium and investigate its relation to the correlation structure of the system, both analytically and numerically. As a main result, we prove that the stability of local expectation values follows from the decay of correlations on the Gibbs state and the Lieb-Robinson bound, and hence that stability always holds at high temperature. We also provide numerical evidence that this stability extends to an even larger regime of interacting long-range systems. Our results support the robustness of analog simulation platforms for long-range models and provide further evidence that computing physical quantities of interest can be significantly easier than performing arbitrary quantum computations."
    links:
      - text: "DOI"
        url: "https://doi.org/10.1103/3wbz-lq3p"
      - text: "arXiv:2506.16451"
        url: "https://arxiv.org/abs/2506.16451"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2506.16451"
      - text: "Plots & data"
        url: "https://zenodo.org/records/16567053"

  - title: "Heisenberg-limited Hamiltonian learning continuous variable systems via engineered dissipation"
    id: heisenberg-limited-learning
    sort_date: "2025-05-31"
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

  - title: "Limits of Approximation of Quantum Markov Semigroups in Infinite-Dimensional Systems"
    id: dissertation
    sort_date: "2025-05-02"
    paper_type: published
    journal: "Dissertation at TUM CIT"
    year: 2025
    authors:
      - name: "Tim Möbus"
        highlight: true
    abstract: "This thesis explores the quantum Zeno effect and the Lie-Trotter product formula on infinite-dimensional quantum mechanical systems, for which optimal and explicit error bounds are proven. Furthermore, we establish sufficient conditions under which a bosonic initial value problem defines a unique quantum time evolution and possesses specific properties, which allows us to derive error bounds for the aforementioned product formula as well as the stability of fixed points. These results find applications in the bosonic cat code and the simulation of local time evolutions."
    links:
      - text: "mediaTUM"
        url: "https://mediatum.ub.tum.de/node?id=1764923"
      - text: "PDF"
        url: "https://mediatum.ub.tum.de/doc/1764923/1764923.pdf"

  - title: "Multi-product Zeno effect achieving higher order convergence rates"
    id: multi-product-zeno
    sort_date: "2026-06-30"
    paper_type: published
    journal: "Quantum 10, 2148 (2026)"
    year: 2026
    authors:
      - name: "Tim Möbus"
        highlight: true
    abstract: "The quantum Zeno effect is a fundamental mechanism for implementing the effective dynamics of projected Hamiltonian and Lindbladian systems. It approximates the target projected evolution by interleaving Hamiltonian or Lindblad dynamics with quantum operations associated with the desired subspace. In contrast to the related Trotter product formula, the best-known convergence rate of the quantum Zeno effect is typically limited to order $1/n$. In this work, we improve this convergence rate by employing a multi-product formula, thereby achieving arbitrarily high-order convergence of the form $1/n^{K+1}$. This yields an improved approximation scheme for Zeno-like expectation values via an efficient post-processing method. The approach combines a modified Chernoff lemma, an adapted Dunford-Segal approximation, holomorphic functional calculus, and Chebyshev interpolation. We illustrate the method with the bosonic cat code and also consider the broader class of systems governed by the Bang-Bang decoupling method."
    links:
      - text: "DOI"
        url: "https://doi.org/10.22331/q-2026-06-30-2148"
      - text: "arXiv:2410.16260"
        url: "https://arxiv.org/abs/2410.16260"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2410.16260"

  - title: "Energy preserving evolutions over Bosonic systems"
    id: energy-preserving-evolutions
    sort_date: "2024-12-04"
    paper_type: published
    journal: "Quantum 8, 1551 (2024)"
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

  - title: "Unified framework for continuity of sandwiched Rényi divergences"
    id: renyi-continuity
    sort_date: "2026-01-01"
    paper_type: published
    journal: "Annales Henri Poincaré 27, 1–50 (2026)"
    year: 2026
    authors:
      - name: "Andreas Bluhm"
      - name: "Ángela Capel"
      - name: "Paul Gondolf"
      - name: "Tim Möbus"
        highlight: true
    abstract: "In this work, we prove uniform continuity bounds for entropic quantities related to the sandwiched Rényi divergences such as the sandwiched Rényi conditional entropy. We follow three different approaches: The first one is the \"almost additive approach\", which exploits the sub-/superadditivity and joint concavity/convexity of the exponential of the divergence. In our second approach, termed the \"operator space approach\", we express the entropic measures as norms and utilize their properties for establishing the bounds. These norms draw inspiration from interpolation space norms. We not only demonstrate the norm properties solely relying on matrix analysis tools but also extend their applicability to a context that holds relevance in resource theories. By this, we extend the strategies of Marwah and Dupuis as well as Beigi and Goodarzi employed in the sandwiched Rényi conditional entropy context. Finally, we merge the approaches into a mixed approach that has some advantageous properties and then discuss in which regimes each bound performs best. Our results improve over the previous best continuity bounds or sometimes even give the first continuity bounds available. In a separate contribution, we use the ALAFF method, developed in a previous article by some of the authors, to study the stability of approximate quantum Markov chains."
    links:
      - text: "DOI"
        url: "https://doi.org/10.1007/s00023-024-01519-x"
      - text: "arXiv:2308.12425"
        url: "https://arxiv.org/abs/2308.12425"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2308.12425.pdf"

  - title: "On Strong Bounds for Trotter and Zeno Product Formulas with Bosonic Applications"
    id: trotter-zeno-bounds
    sort_date: "2024-07-25"
    paper_type: published
    journal: "Quantum 8, 1424 (2024)"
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

  - title: "Learning and simulating bosonic systems via finite-energy locality"
    id: finite-energy-locality
    sort_date: "2023-07-27"
    paper_type: preprint
    status: "Talk at TQC 2024, Submitted to a journal"
    year: 2023
    authors:
      - name: "Tim Möbus"
        highlight: true
      - name: "Andreas Bluhm"
      - name: "Matthias C. Caro"
      - name: "Albert H. Werner"
      - name: "Cambyse Rouzé"
    abstract: "Bosonic devices promise applications in simulation, sensing and quantum error correction, but infinite-dimensional local Hilbert spaces obstruct the locality tools that make qubit dynamics efficiently learnable and simulable. We establish a finite-energy locality principle for geometrically local bosonic open systems satisfying photon-number moment propagation. It compares unbounded generators with Galerkin cutoffs, transferring finite-dimensional Lieb--Robinson, product-formula and circuit techniques to bosons with explicit errors. For this moment-controlled class, we obtain, to our knowledge, the first model-independent weak Lieb--Robinson bounds beyond Bose--Hubbard-type dynamics, together with quantitative Trotter and simulation guarantees for polynomial bosonic GKSL generators. As a central application, coherent-state preparation and local heterodyne detection suffice to learn coefficients of a known bounded-degree polynomial Hamiltonian ansatz local on a bounded-growth interaction graph to accuracy $\\varepsilon$ and failure probability $\\delta$, with sample complexity and total evolution time both $\\widetilde{\\mathcal{O}}(\\varepsilon^{-2}\\log(m/\\delta))$, where $m$ counts on-site and interaction terms. This matches the best known finite-dimensional locality-assisted scaling in accuracy and system size, up to polylogarithmic factors. The assumptions hold for Bose--Hubbard and quadratic dynamics without added dissipation; for more general local polynomial Hamiltonians they can be supplied natively or engineered by known multi-photon loss in stabilized bosonic architectures."
    links:
      - text: "arXiv:2307.15026"
        url: "https://arxiv.org/abs/2307.15026"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2307.15026"

  - title: "Optimal convergence rate in the quantum Zeno effect for open quantum systems in infinite dimensions"
    id: optimal-zeno-convergence
    sort_date: "2023-05-01"
    paper_type: published
    journal: "Annales Henri Poincaré 24, 1617–1659 (2023)"
    year: 2023
    authors:
      - name: "Tim Möbus"
        highlight: true
      - name: "Cambyse Rouzé"
    abstract: "In open quantum systems, the quantum Zeno effect consists in frequent applications of a given quantum operation, e.g. a measurement, used to restrict the time evolution (due e.g. to decoherence) to states that are invariant under the quantum operation. In an abstract setting, the Zeno sequence is an alternating concatenation of a contraction operator (quantum operation) and a $C_0$-contraction semigroup (time evolution) on a Banach space. In this paper, we prove the optimal convergence rate of order $\\tfrac{1}{n}$ of the Zeno sequence by proving explicit error bounds. For that, we derive a new Chernoff-type $\\sqrt{n}$-Lemma, which we believe to be of independent interest. Moreover, we generalize the convergence result for the Zeno effect in two directions: We weaken the assumptions on the generator, inducing the Zeno dynamics generated by an unbounded generator and we improve the convergence to the uniform topology. Finally, we provide a large class of examples arising from our assumptions."
    links:
      - text: "DOI"
        url: "https://doi.org/10.1007/s00023-022-01241-6"
      - text: "arXiv:2111.13911"
        url: "https://arxiv.org/abs/2111.13911"
      - text: "PDF"
        url: "https://arxiv.org/pdf/2111.13911"

  - title: "Quantum Zeno effect generalized"
    id: generalized-zeno
    sort_date: "2019-05-01"
    paper_type: published
    journal: "Journal of Mathematical Physics 60, 052201 (2019), BA thesis"
    year: 2019
    authors:
      - name: "Tim Möbus"
        highlight: true
      - name: "Michael M. Wolf"
    abstract: "The quantum Zeno effect, in its original form, uses frequent projective measurements to freeze the evolution of a quantum system that is initially governed by a fixed Hamiltonian. We generalize this effect simultaneously in three directions by allowing open system dynamics, time-dependent evolution equations and general quantum operations in place of projective measurements. More precisely, we study Markovian master equations with bounded generators whose time dependence is Lipschitz continuous. Under a spectral gap condition on the quantum operation, we show how frequent measurements again freeze the evolution outside an invariant subspace. Inside this space the evolution is described by a modified master equation. "
    links:
      - text: "DOI"
        url: "https://doi.org/10.1063/1.5090912"
      - text: "arXiv:1901.09393"
        url: "https://arxiv.org/abs/1901.09393"
      - text: "PDF"
        url: "https://arxiv.org/pdf/1901.09393"
---
