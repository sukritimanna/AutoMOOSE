[GlobalParams]
  op_num = 20
  var_name_base = gr
[]

[Mesh]
  type = GeneratedMesh
  dim = 2
  elem_type = QUAD4
  nx = 80
  ny = 80
  xmin = 0
  xmax = 500
  ymin = 0
  ymax = 500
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
  [PolycrystalICs]
    [PolycrystalVoronoi]
      grain_num = 20
      rand_seed = 12345
    []
  []
[]

[Kernels]
  [gr0_dot]
    type = TimeDerivative
    variable = gr0
  []
  [gr0_bulk]
    type = ACGrGrPoly
    variable = gr0
    v = 'gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr0_interface]
    type = ACInterface
    variable = gr0
    mob_name = L
    kappa_name = kappa_op
  []

  [gr1_dot]
    type = TimeDerivative
    variable = gr1
  []
  [gr1_bulk]
    type = ACGrGrPoly
    variable = gr1
    v = 'gr0 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr1_interface]
    type = ACInterface
    variable = gr1
    mob_name = L
    kappa_name = kappa_op
  []

  [gr2_dot]
    type = TimeDerivative
    variable = gr2
  []
  [gr2_bulk]
    type = ACGrGrPoly
    variable = gr2
    v = 'gr0 gr1 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr2_interface]
    type = ACInterface
    variable = gr2
    mob_name = L
    kappa_name = kappa_op
  []

  [gr3_dot]
    type = TimeDerivative
    variable = gr3
  []
  [gr3_bulk]
    type = ACGrGrPoly
    variable = gr3
    v = 'gr0 gr1 gr2 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr3_interface]
    type = ACInterface
    variable = gr3
    mob_name = L
    kappa_name = kappa_op
  []

  [gr4_dot]
    type = TimeDerivative
    variable = gr4
  []
  [gr4_bulk]
    type = ACGrGrPoly
    variable = gr4
    v = 'gr0 gr1 gr2 gr3 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr4_interface]
    type = ACInterface
    variable = gr4
    mob_name = L
    kappa_name = kappa_op
  []

  [gr5_dot]
    type = TimeDerivative
    variable = gr5
  []
  [gr5_bulk]
    type = ACGrGrPoly
    variable = gr5
    v = 'gr0 gr1 gr2 gr3 gr4 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr5_interface]
    type = ACInterface
    variable = gr5
    mob_name = L
    kappa_name = kappa_op
  []

  [gr6_dot]
    type = TimeDerivative
    variable = gr6
  []
  [gr6_bulk]
    type = ACGrGrPoly
    variable = gr6
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr6_interface]
    type = ACInterface
    variable = gr6
    mob_name = L
    kappa_name = kappa_op
  []

  [gr7_dot]
    type = TimeDerivative
    variable = gr7
  []
  [gr7_bulk]
    type = ACGrGrPoly
    variable = gr7
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr7_interface]
    type = ACInterface
    variable = gr7
    mob_name = L
    kappa_name = kappa_op
  []

  [gr8_dot]
    type = TimeDerivative
    variable = gr8
  []
  [gr8_bulk]
    type = ACGrGrPoly
    variable = gr8
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr8_interface]
    type = ACInterface
    variable = gr8
    mob_name = L
    kappa_name = kappa_op
  []

  [gr9_dot]
    type = TimeDerivative
    variable = gr9
  []
  [gr9_bulk]
    type = ACGrGrPoly
    variable = gr9
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr9_interface]
    type = ACInterface
    variable = gr9
    mob_name = L
    kappa_name = kappa_op
  []

  [gr10_dot]
    type = TimeDerivative
    variable = gr10
  []
  [gr10_bulk]
    type = ACGrGrPoly
    variable = gr10
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr10_interface]
    type = ACInterface
    variable = gr10
    mob_name = L
    kappa_name = kappa_op
  []

  [gr11_dot]
    type = TimeDerivative
    variable = gr11
  []
  [gr11_bulk]
    type = ACGrGrPoly
    variable = gr11
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr11_interface]
    type = ACInterface
    variable = gr11
    mob_name = L
    kappa_name = kappa_op
  []

  [gr12_dot]
    type = TimeDerivative
    variable = gr12
  []
  [gr12_bulk]
    type = ACGrGrPoly
    variable = gr12
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr12_interface]
    type = ACInterface
    variable = gr12
    mob_name = L
    kappa_name = kappa_op
  []

  [gr13_dot]
    type = TimeDerivative
    variable = gr13
  []
  [gr13_bulk]
    type = ACGrGrPoly
    variable = gr13
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr13_interface]
    type = ACInterface
    variable = gr13
    mob_name = L
    kappa_name = kappa_op
  []

  [gr14_dot]
    type = TimeDerivative
    variable = gr14
  []
  [gr14_bulk]
    type = ACGrGrPoly
    variable = gr14
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr14_interface]
    type = ACInterface
    variable = gr14
    mob_name = L
    kappa_name = kappa_op
  []

  [gr15_dot]
    type = TimeDerivative
    variable = gr15
  []
  [gr15_bulk]
    type = ACGrGrPoly
    variable = gr15
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr16 gr17 gr18 gr19'
    mob_name = L
  []
  [gr15_interface]
    type = ACInterface
    variable = gr15
    mob_name = L
    kappa_name = kappa_op
  []

  [gr16_dot]
    type = TimeDerivative
    variable = gr16
  []
  [gr16_bulk]
    type = ACGrGrPoly
    variable = gr16
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr17 gr18 gr19'
    mob_name = L
  []
  [gr16_interface]
    type = ACInterface
    variable = gr16
    mob_name = L
    kappa_name = kappa_op
  []

  [gr17_dot]
    type = TimeDerivative
    variable = gr17
  []
  [gr17_bulk]
    type = ACGrGrPoly
    variable = gr17
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr18 gr19'
    mob_name = L
  []
  [gr17_interface]
    type = ACInterface
    variable = gr17
    mob_name = L
    kappa_name = kappa_op
  []

  [gr18_dot]
    type = TimeDerivative
    variable = gr18
  []
  [gr18_bulk]
    type = ACGrGrPoly
    variable = gr18
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr19'
    mob_name = L
  []
  [gr18_interface]
    type = ACInterface
    variable = gr18
    mob_name = L
    kappa_name = kappa_op
  []

  [gr19_dot]
    type = TimeDerivative
    variable = gr19
  []
  [gr19_bulk]
    type = ACGrGrPoly
    variable = gr19
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18'
    mob_name = L
  []
  [gr19_interface]
    type = ACInterface
    variable = gr19
    mob_name = L
    kappa_name = kappa_op
  []
[]

[BCs]
  [Periodic]
    [all]
      variable = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
      auto_direction = 'x y'
    []
  []
[]

[Materials]
  [grain_boundary_evolution]
    type = GBEvolution
    T = 475
    wGB = 14
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    molar_volume = 7.11e-6
    length_scale = 1.0e-9
    time_scale = 1.0
  []
[]

[Preconditioning]
  [smp]
    type = SMP
    full = true
  []
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON

  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  nl_max_its = 20
  l_tol = 1e-4
  l_max_its = 50

  start_time = 0
  end_time = 1000

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    dtmin = 1e-6
    dtmax = 10
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.5
    cutback_factor = 0.5
  []
[]

[Outputs]
  exodus = true
  csv = true
  execute_on = 'initial timestep_end'
[]