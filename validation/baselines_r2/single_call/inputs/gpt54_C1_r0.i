# 2D polycrystalline grain-growth using GBEvolution with Voronoi IC
# Periodic square domain, 20 grains, adaptive time stepping, T = 450 K

[Mesh]
  [gen]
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
  [PolyIC]
    type = PolycrystalVoronoi
    variable = gr0
    grain_num = 20
    rand_seed = 12345
    int_width = 0.02
  []
[]

[UserObjects]
  [voronoi]
    type = PolycrystalVoronoi
    grain_num = 20
    rand_seed = 12345
    int_width = 0.02
  []
  [gb]
    type = GBEvolution
    T = 450
    wGB = 1.0
    length_scale = 1.0
    time_scale = 1.0
    GBmob0 = 1.0
    Q = 0.0
  []
[]

[Functions]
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

  [acbulk_gr0]
    type = ACGrGrPoly
    variable = gr0
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr1]
    type = ACGrGrPoly
    variable = gr1
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr2]
    type = ACGrGrPoly
    variable = gr2
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr3]
    type = ACGrGrPoly
    variable = gr3
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr4]
    type = ACGrGrPoly
    variable = gr4
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr5]
    type = ACGrGrPoly
    variable = gr5
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr6]
    type = ACGrGrPoly
    variable = gr6
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr7]
    type = ACGrGrPoly
    variable = gr7
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr8]
    type = ACGrGrPoly
    variable = gr8
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr9]
    type = ACGrGrPoly
    variable = gr9
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr10]
    type = ACGrGrPoly
    variable = gr10
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr11]
    type = ACGrGrPoly
    variable = gr11
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr12]
    type = ACGrGrPoly
    variable = gr12
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr13]
    type = ACGrGrPoly
    variable = gr13
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr14]
    type = ACGrGrPoly
    variable = gr14
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr15]
    type = ACGrGrPoly
    variable = gr15
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr16]
    type = ACGrGrPoly
    variable = gr16
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr17]
    type = ACGrGrPoly
    variable = gr17
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr18]
    type = ACGrGrPoly
    variable = gr18
    mob_name = L
    gamma_asymm = 0.0
  []
  [acbulk_gr19]
    type = ACGrGrPoly
    variable = gr19
    mob_name = L
    gamma_asymm = 0.0
  []

  [acint_gr0]
    type = ACInterface
    variable = gr0
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr1]
    type = ACInterface
    variable = gr1
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr2]
    type = ACInterface
    variable = gr2
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr3]
    type = ACInterface
    variable = gr3
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr4]
    type = ACInterface
    variable = gr4
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr5]
    type = ACInterface
    variable = gr5
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr6]
    type = ACInterface
    variable = gr6
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr7]
    type = ACInterface
    variable = gr7
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr8]
    type = ACInterface
    variable = gr8
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr9]
    type = ACInterface
    variable = gr9
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr10]
    type = ACInterface
    variable = gr10
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr11]
    type = ACInterface
    variable = gr11
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr12]
    type = ACInterface
    variable = gr12
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr13]
    type = ACInterface
    variable = gr13
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr14]
    type = ACInterface
    variable = gr14
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr15]
    type = ACInterface
    variable = gr15
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr16]
    type = ACInterface
    variable = gr16
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr17]
    type = ACInterface
    variable = gr17
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr18]
    type = ACInterface
    variable = gr18
    mob_name = L
    kappa_name = kappa_op
  []
  [acint_gr19]
    type = ACInterface
    variable = gr19
    mob_name = L
    kappa_name = kappa_op
  []
[]

[Materials]
  [consts]
    type = GenericConstantMaterial
    prop_names = 'L kappa_op'
    prop_values = '1.0 1.0'
  []
[]

[BCs]
  [periodic]
    type = Periodic
    variable = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    primary = 'left bottom'
    secondary = 'right top'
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

  dt = 1.0e-4
  dtmin = 1.0e-6
  dtmax = 1.0e-2
  end_time = 1.0

  [TimeStepper]
    type = IterationAdaptiveDT
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
  []

  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-11
  l_tol = 1e-6
  l_max_its = 50
  nl_max_its = 25
[]

[Outputs]
  exodus = true
  csv = true
[]