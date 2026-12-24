# 2D polycrystalline grain-growth with GBEvolution and Voronoi IC
# Periodic square domain, 20 grains, adaptive time stepping

[GlobalParams]
  op_num = 20
[]

[Mesh]
  coord_type = XY
  [generated_mesh]
    type = GeneratedMeshGenerator
    dim = 2
    nx = 64
    ny = 64
    xmin = 0.0
    xmax = 1.0
    ymin = 0.0
    ymax = 1.0
  []
[]

[Variables]
  [gr0]
    order = FIRST
    family = LAGRANGE
  []
  [gr1]
    order = FIRST
    family = LAGRANGE
  []
  [gr2]
    order = FIRST
    family = LAGRANGE
  []
  [gr3]
    order = FIRST
    family = LAGRANGE
  []
  [gr4]
    order = FIRST
    family = LAGRANGE
  []
  [gr5]
    order = FIRST
    family = LAGRANGE
  []
  [gr6]
    order = FIRST
    family = LAGRANGE
  []
  [gr7]
    order = FIRST
    family = LAGRANGE
  []
  [gr8]
    order = FIRST
    family = LAGRANGE
  []
  [gr9]
    order = FIRST
    family = LAGRANGE
  []
  [gr10]
    order = FIRST
    family = LAGRANGE
  []
  [gr11]
    order = FIRST
    family = LAGRANGE
  []
  [gr12]
    order = FIRST
    family = LAGRANGE
  []
  [gr13]
    order = FIRST
    family = LAGRANGE
  []
  [gr14]
    order = FIRST
    family = LAGRANGE
  []
  [gr15]
    order = FIRST
    family = LAGRANGE
  []
  [gr16]
    order = FIRST
    family = LAGRANGE
  []
  [gr17]
    order = FIRST
    family = LAGRANGE
  []
  [gr18]
    order = FIRST
    family = LAGRANGE
  []
  [gr19]
    order = FIRST
    family = LAGRANGE
  []
[]

[ICs]
  [PolycrystalIC]
    type = PolycrystalVoronoi
    variable = gr0
    op_num = 20
    rand_seed = 12345
    grain_num = 20
    columnar_3D = false
  []
[]

[UserObjects]
  [voronoi]
    type = PolycrystalVoronoi
    op_num = 20
    grain_num = 20
    rand_seed = 12345
    columnar_3D = false
  []
[]

[Functions]
[]

[AuxVariables]
  [bnds]
    order = CONSTANT
    family = MONOMIAL
  []
[]

[AuxKernels]
  [bnds]
    type = BndsCalcAux
    variable = bnds
    op_num = 20
  []
[]

[Kernels]
  [time_gr0]
    type = TimeDerivative
    variable = gr0
  []
  [time_gr1]
    type = TimeDerivative
    variable = gr1
  []
  [time_gr2]
    type = TimeDerivative
    variable = gr2
  []
  [time_gr3]
    type = TimeDerivative
    variable = gr3
  []
  [time_gr4]
    type = TimeDerivative
    variable = gr4
  []
  [time_gr5]
    type = TimeDerivative
    variable = gr5
  []
  [time_gr6]
    type = TimeDerivative
    variable = gr6
  []
  [time_gr7]
    type = TimeDerivative
    variable = gr7
  []
  [time_gr8]
    type = TimeDerivative
    variable = gr8
  []
  [time_gr9]
    type = TimeDerivative
    variable = gr9
  []
  [time_gr10]
    type = TimeDerivative
    variable = gr10
  []
  [time_gr11]
    type = TimeDerivative
    variable = gr11
  []
  [time_gr12]
    type = TimeDerivative
    variable = gr12
  []
  [time_gr13]
    type = TimeDerivative
    variable = gr13
  []
  [time_gr14]
    type = TimeDerivative
    variable = gr14
  []
  [time_gr15]
    type = TimeDerivative
    variable = gr15
  []
  [time_gr16]
    type = TimeDerivative
    variable = gr16
  []
  [time_gr17]
    type = TimeDerivative
    variable = gr17
  []
  [time_gr18]
    type = TimeDerivative
    variable = gr18
  []
  [time_gr19]
    type = TimeDerivative
    variable = gr19
  []

  [ie_gr0]
    type = ACGrGrPoly
    variable = gr0
    v = 'gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr1]
    type = ACGrGrPoly
    variable = gr1
    v = 'gr0 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr2]
    type = ACGrGrPoly
    variable = gr2
    v = 'gr0 gr1 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr3]
    type = ACGrGrPoly
    variable = gr3
    v = 'gr0 gr1 gr2 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr4]
    type = ACGrGrPoly
    variable = gr4
    v = 'gr0 gr1 gr2 gr3 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr5]
    type = ACGrGrPoly
    variable = gr5
    v = 'gr0 gr1 gr2 gr3 gr4 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr6]
    type = ACGrGrPoly
    variable = gr6
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr7]
    type = ACGrGrPoly
    variable = gr7
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr8]
    type = ACGrGrPoly
    variable = gr8
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr9]
    type = ACGrGrPoly
    variable = gr9
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr10]
    type = ACGrGrPoly
    variable = gr10
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr11]
    type = ACGrGrPoly
    variable = gr11
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr12]
    type = ACGrGrPoly
    variable = gr12
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr13]
    type = ACGrGrPoly
    variable = gr13
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr14]
    type = ACGrGrPoly
    variable = gr14
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr15]
    type = ACGrGrPoly
    variable = gr15
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr16]
    type = ACGrGrPoly
    variable = gr16
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr17 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr17]
    type = ACGrGrPoly
    variable = gr17
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr18 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr18]
    type = ACGrGrPoly
    variable = gr18
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr19'
    mob_name = L
    gamma_asymm = 0.0
  []
  [ie_gr19]
    type = ACGrGrPoly
    variable = gr19
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18'
    mob_name = L
    gamma_asymm = 0.0
  []

  [int_gr0]
    type = ACInterface
    variable = gr0
    mob_name = L
    kappa_name = kappa
  []
  [int_gr1]
    type = ACInterface
    variable = gr1
    mob_name = L
    kappa_name = kappa
  []
  [int_gr2]
    type = ACInterface
    variable = gr2
    mob_name = L
    kappa_name = kappa
  []
  [int_gr3]
    type = ACInterface
    variable = gr3
    mob_name = L
    kappa_name = kappa
  []
  [int_gr4]
    type = ACInterface
    variable = gr4
    mob_name = L
    kappa_name = kappa
  []
  [int_gr5]
    type = ACInterface
    variable = gr5
    mob_name = L
    kappa_name = kappa
  []
  [int_gr6]
    type = ACInterface
    variable = gr6
    mob_name = L
    kappa_name = kappa
  []
  [int_gr7]
    type = ACInterface
    variable = gr7
    mob_name = L
    kappa_name = kappa
  []
  [int_gr8]
    type = ACInterface
    variable = gr8
    mob_name = L
    kappa_name = kappa
  []
  [int_gr9]
    type = ACInterface
    variable = gr9
    mob_name = L
    kappa_name = kappa
  []
  [int_gr10]
    type = ACInterface
    variable = gr10
    mob_name = L
    kappa_name = kappa
  []
  [int_gr11]
    type = ACInterface
    variable = gr11
    mob_name = L
    kappa_name = kappa
  []
  [int_gr12]
    type = ACInterface
    variable = gr12
    mob_name = L
    kappa_name = kappa
  []
  [int_gr13]
    type = ACInterface
    variable = gr13
    mob_name = L
    kappa_name = kappa
  []
  [int_gr14]
    type = ACInterface
    variable = gr14
    mob_name = L
    kappa_name = kappa
  []
  [int_gr15]
    type = ACInterface
    variable = gr15
    mob_name = L
    kappa_name = kappa
  []
  [int_gr16]
    type = ACInterface
    variable = gr16
    mob_name = L
    kappa_name = kappa
  []
  [int_gr17]
    type = ACInterface
    variable = gr17
    mob_name = L
    kappa_name = kappa
  []
  [int_gr18]
    type = ACInterface
    variable = gr18
    mob_name = L
    kappa_name = kappa
  []
  [int_gr19]
    type = ACInterface
    variable = gr19
    mob_name = L
    kappa_name = kappa
  []
[]

[Materials]
  [gb]
    type = GBEvolution
    T = 475
    wGB = 1.0
    length_scale = 1.0
    time_scale = 1.0
    molar_volume = 1.0
    GBmob0 = 2.5e-6
    Q = 0.23
    sigma0 = 0.708
    kappa_name = kappa
    mob_name = L
  []
[]

[BCs]
  [Periodic]
    [all]
      auto_direction = 'x y'
    []
  []
[]

[Preconditioning]
  [SMP]
    type = SMP
    full = true
  []
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON

  dt = 1.0e-4
  end_time = 10.0

  l_tol = 1.0e-4
  l_max_its = 50
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10
  nl_max_its = 20

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 1.0e-4
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.25
    cutback_factor = 0.5
    dtmin = 1.0e-8
    dtmax = 1.0e-2
  []
[]

[Outputs]
  exodus = true
  csv = true
[]