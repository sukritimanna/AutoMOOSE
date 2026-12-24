[Mesh]
  [gen]
    type = GeneratedMeshGenerator
    dim = 2
    nx = 128
    ny = 128
    xmin = 0.0
    xmax = 1.0
    ymin = 0.0
    ymax = 1.0
  []
  [periodic]
    type = SideSetsBetweenSubdomainsGenerator
    input = gen
  []
[]

[GlobalParams]
  op_num = 20
  var_name_base = gr
[]

[Variables]
  [gr0]
  []
  [gr1]
  []
  [gr2]
  []
  [gr3]
  []
  [gr4]
  []
  [gr5]
  []
  [gr6]
  []
  [gr7]
  []
  [gr8]
  []
  [gr9]
  []
  [gr10]
  []
  [gr11]
  []
  [gr12]
  []
  [gr13]
  []
  [gr14]
  []
  [gr15]
  []
  [gr16]
  []
  [gr17]
  []
  [gr18]
  []
  [gr19]
  []
[]

[ICs]
  [PolyICs]
    type = PolycrystalVoronoi
    variable = gr0
    op_num = 20
    grain_num = 20
    rand_seed = 12345
    coloring_algorithm = jp
  []
[]

[Functions]
  [Td]
    type = ParsedFunction
    expression = 475.0
  []
[]

[UserObjects]
  [grain_growth]
    type = GBEvolution
    T = Td
    wGB = 1.0
    length_scale = 1.0
    time_scale = 1.0
    GBmob0 = 1.0
    Q = 0.0
  []
[]

[Kernels]
  [time]
    type = TimeDerivative
    variable = gr0
  []
  [AllenCahn0]
    type = ACGrGrPoly
    variable = gr0
    v = gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface0]
    type = ACInterface
    variable = gr0
    mob_name = L
    kappa_name = kappa_op
  []

  [time1]
    type = TimeDerivative
    variable = gr1
  []
  [AllenCahn1]
    type = ACGrGrPoly
    variable = gr1
    v = gr0 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface1]
    type = ACInterface
    variable = gr1
    mob_name = L
    kappa_name = kappa_op
  []

  [time2]
    type = TimeDerivative
    variable = gr2
  []
  [AllenCahn2]
    type = ACGrGrPoly
    variable = gr2
    v = gr0 gr1 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface2]
    type = ACInterface
    variable = gr2
    mob_name = L
    kappa_name = kappa_op
  []

  [time3]
    type = TimeDerivative
    variable = gr3
  []
  [AllenCahn3]
    type = ACGrGrPoly
    variable = gr3
    v = gr0 gr1 gr2 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface3]
    type = ACInterface
    variable = gr3
    mob_name = L
    kappa_name = kappa_op
  []

  [time4]
    type = TimeDerivative
    variable = gr4
  []
  [AllenCahn4]
    type = ACGrGrPoly
    variable = gr4
    v = gr0 gr1 gr2 gr3 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface4]
    type = ACInterface
    variable = gr4
    mob_name = L
    kappa_name = kappa_op
  []

  [time5]
    type = TimeDerivative
    variable = gr5
  []
  [AllenCahn5]
    type = ACGrGrPoly
    variable = gr5
    v = gr0 gr1 gr2 gr3 gr4 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface5]
    type = ACInterface
    variable = gr5
    mob_name = L
    kappa_name = kappa_op
  []

  [time6]
    type = TimeDerivative
    variable = gr6
  []
  [AllenCahn6]
    type = ACGrGrPoly
    variable = gr6
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface6]
    type = ACInterface
    variable = gr6
    mob_name = L
    kappa_name = kappa_op
  []

  [time7]
    type = TimeDerivative
    variable = gr7
  []
  [AllenCahn7]
    type = ACGrGrPoly
    variable = gr7
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface7]
    type = ACInterface
    variable = gr7
    mob_name = L
    kappa_name = kappa_op
  []

  [time8]
    type = TimeDerivative
    variable = gr8
  []
  [AllenCahn8]
    type = ACGrGrPoly
    variable = gr8
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface8]
    type = ACInterface
    variable = gr8
    mob_name = L
    kappa_name = kappa_op
  []

  [time9]
    type = TimeDerivative
    variable = gr9
  []
  [AllenCahn9]
    type = ACGrGrPoly
    variable = gr9
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface9]
    type = ACInterface
    variable = gr9
    mob_name = L
    kappa_name = kappa_op
  []

  [time10]
    type = TimeDerivative
    variable = gr10
  []
  [AllenCahn10]
    type = ACGrGrPoly
    variable = gr10
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface10]
    type = ACInterface
    variable = gr10
    mob_name = L
    kappa_name = kappa_op
  []

  [time11]
    type = TimeDerivative
    variable = gr11
  []
  [AllenCahn11]
    type = ACGrGrPoly
    variable = gr11
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface11]
    type = ACInterface
    variable = gr11
    mob_name = L
    kappa_name = kappa_op
  []

  [time12]
    type = TimeDerivative
    variable = gr12
  []
  [AllenCahn12]
    type = ACGrGrPoly
    variable = gr12
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr13 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface12]
    type = ACInterface
    variable = gr12
    mob_name = L
    kappa_name = kappa_op
  []

  [time13]
    type = TimeDerivative
    variable = gr13
  []
  [AllenCahn13]
    type = ACGrGrPoly
    variable = gr13
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr14 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface13]
    type = ACInterface
    variable = gr13
    mob_name = L
    kappa_name = kappa_op
  []

  [time14]
    type = TimeDerivative
    variable = gr14
  []
  [AllenCahn14]
    type = ACGrGrPoly
    variable = gr14
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr15 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface14]
    type = ACInterface
    variable = gr14
    mob_name = L
    kappa_name = kappa_op
  []

  [time15]
    type = TimeDerivative
    variable = gr15
  []
  [AllenCahn15]
    type = ACGrGrPoly
    variable = gr15
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr16 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface15]
    type = ACInterface
    variable = gr15
    mob_name = L
    kappa_name = kappa_op
  []

  [time16]
    type = TimeDerivative
    variable = gr16
  []
  [AllenCahn16]
    type = ACGrGrPoly
    variable = gr16
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr17 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface16]
    type = ACInterface
    variable = gr16
    mob_name = L
    kappa_name = kappa_op
  []

  [time17]
    type = TimeDerivative
    variable = gr17
  []
  [AllenCahn17]
    type = ACGrGrPoly
    variable = gr17
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr18 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface17]
    type = ACInterface
    variable = gr17
    mob_name = L
    kappa_name = kappa_op
  []

  [time18]
    type = TimeDerivative
    variable = gr18
  []
  [AllenCahn18]
    type = ACGrGrPoly
    variable = gr18
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr19
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface18]
    type = ACInterface
    variable = gr18
    mob_name = L
    kappa_name = kappa_op
  []

  [time19]
    type = TimeDerivative
    variable = gr19
  []
  [AllenCahn19]
    type = ACGrGrPoly
    variable = gr19
    v = gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18
    mob_name = L
    gamma_asymm = 0.0
  []
  [ACInterface19]
    type = ACInterface
    variable = gr19
    mob_name = L
    kappa_name = kappa_op
  []
[]

[Materials]
  [constants]
    type = GenericConstantMaterial
    prop_names = 'L kappa_op'
    prop_values = '1.0 1.0'
  []
[]

[BCs]
  [Periodic]
    [all]
      auto_direction = 'x y'
    []
  []
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON
  dt = 1e-3
  end_time = 10.0
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  l_tol = 1e-6
  l_max_its = 50
  nl_max_its = 20

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 1e-3
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
    dt_min = 1e-6
    dt_max = 1e-1
  []
[]

[Preconditioning]
  [SMP]
    type = SMP
    full = true
  []
[]

[Outputs]
  exodus = true
  csv = true
[]