
[Mesh]
  [generated]
    type = GeneratedMeshGenerator
    dim = 2
    nx = 128
    ny = 128
    xmax = 512
    ymax = 512
  []
[]

[GlobalParams]
  op_num = 20
  var_name_base = gr
[]

[Variables]
  [./gr0]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr1]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr2]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr3]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr4]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr5]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr6]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr7]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr8]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr9]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr10]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr11]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr12]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr13]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr14]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr15]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr16]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr17]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr18]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr19]
    order = FIRST
    family = LAGRANGE
  [../]
[]

[UserObjects]
  [voronoi]
    type = PolycrystalVoronoi
    grain_num = 20
    rand_seed = 10
  []
[]

[ICs]
  [gr0_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr0
  []
  [gr1_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr1
  []
  [gr2_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr2
  []
  [gr3_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr3
  []
  [gr4_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr4
  []
  [gr5_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr5
  []
  [gr6_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr6
  []
  [gr7_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr7
  []
  [gr8_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr8
  []
  [gr9_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr9
  []
  [gr10_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr10
  []
  [gr11_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr11
  []
  [gr12_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr12
  []
  [gr13_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr13
  []
  [gr14_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr14
  []
  [gr15_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr15
  []
  [gr16_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr16
  []
  [gr17_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr17
  []
  [gr18_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr18
  []
  [gr19_ic]
    type = PolycrystalColoringIC
    polycrystal_ic_uo = voronoi
    variable = gr19
  []
[]

[Kernels]
  [./gr0_dt]
    type = TimeDerivative
    variable = gr0
  [../]
  [./gr0_int]
    type = ACInterface
    variable = gr0
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr0_bulk]
    type = ACGBPoly
    variable = gr0
    mob_name = GBMobility
  [../]
  [./gr1_dt]
    type = TimeDerivative
    variable = gr1
  [../]
  [./gr1_int]
    type = ACInterface
    variable = gr1
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr1_bulk]
    type = ACGBPoly
    variable = gr1
    mob_name = GBMobility
  [../]
  [./gr2_dt]
    type = TimeDerivative
    variable = gr2
  [../]
  [./gr2_int]
    type = ACInterface
    variable = gr2
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr2_bulk]
    type = ACGBPoly
    variable = gr2
    mob_name = GBMobility
  [../]
  [./gr3_dt]
    type = TimeDerivative
    variable = gr3
  [../]
  [./gr3_int]
    type = ACInterface
    variable = gr3
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr3_bulk]
    type = ACGBPoly
    variable = gr3
    mob_name = GBMobility
  [../]
  [./gr4_dt]
    type = TimeDerivative
    variable = gr4
  [../]
  [./gr4_int]
    type = ACInterface
    variable = gr4
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr4_bulk]
    type = ACGBPoly
    variable = gr4
    mob_name = GBMobility
  [../]
  [./gr5_dt]
    type = TimeDerivative
    variable = gr5
  [../]
  [./gr5_int]
    type = ACInterface
    variable = gr5
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr5_bulk]
    type = ACGBPoly
    variable = gr5
    mob_name = GBMobility
  [../]
  [./gr6_dt]
    type = TimeDerivative
    variable = gr6
  [../]
  [./gr6_int]
    type = ACInterface
    variable = gr6
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr6_bulk]
    type = ACGBPoly
    variable = gr6
    mob_name = GBMobility
  [../]
  [./gr7_dt]
    type = TimeDerivative
    variable = gr7
  [../]
  [./gr7_int]
    type = ACInterface
    variable = gr7
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr7_bulk]
    type = ACGBPoly
    variable = gr7
    mob_name = GBMobility
  [../]
  [./gr8_dt]
    type = TimeDerivative
    variable = gr8
  [../]
  [./gr8_int]
    type = ACInterface
    variable = gr8
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr8_bulk]
    type = ACGBPoly
    variable = gr8
    mob_name = GBMobility
  [../]
  [./gr9_dt]
    type = TimeDerivative
    variable = gr9
  [../]
  [./gr9_int]
    type = ACInterface
    variable = gr9
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr9_bulk]
    type = ACGBPoly
    variable = gr9
    mob_name = GBMobility
  [../]
  [./gr10_dt]
    type = TimeDerivative
    variable = gr10
  [../]
  [./gr10_int]
    type = ACInterface
    variable = gr10
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr10_bulk]
    type = ACGBPoly
    variable = gr10
    mob_name = GBMobility
  [../]
  [./gr11_dt]
    type = TimeDerivative
    variable = gr11
  [../]
  [./gr11_int]
    type = ACInterface
    variable = gr11
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr11_bulk]
    type = ACGBPoly
    variable = gr11
    mob_name = GBMobility
  [../]
  [./gr12_dt]
    type = TimeDerivative
    variable = gr12
  [../]
  [./gr12_int]
    type = ACInterface
    variable = gr12
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr12_bulk]
    type = ACGBPoly
    variable = gr12
    mob_name = GBMobility
  [../]
  [./gr13_dt]
    type = TimeDerivative
    variable = gr13
  [../]
  [./gr13_int]
    type = ACInterface
    variable = gr13
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr13_bulk]
    type = ACGBPoly
    variable = gr13
    mob_name = GBMobility
  [../]
  [./gr14_dt]
    type = TimeDerivative
    variable = gr14
  [../]
  [./gr14_int]
    type = ACInterface
    variable = gr14
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr14_bulk]
    type = ACGBPoly
    variable = gr14
    mob_name = GBMobility
  [../]
  [./gr15_dt]
    type = TimeDerivative
    variable = gr15
  [../]
  [./gr15_int]
    type = ACInterface
    variable = gr15
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr15_bulk]
    type = ACGBPoly
    variable = gr15
    mob_name = GBMobility
  [../]
  [./gr16_dt]
    type = TimeDerivative
    variable = gr16
  [../]
  [./gr16_int]
    type = ACInterface
    variable = gr16
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr16_bulk]
    type = ACGBPoly
    variable = gr16
    mob_name = GBMobility
  [../]
  [./gr17_dt]
    type = TimeDerivative
    variable = gr17
  [../]
  [./gr17_int]
    type = ACInterface
    variable = gr17
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr17_bulk]
    type = ACGBPoly
    variable = gr17
    mob_name = GBMobility
  [../]
  [./gr18_dt]
    type = TimeDerivative
    variable = gr18
  [../]
  [./gr18_int]
    type = ACInterface
    variable = gr18
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr18_bulk]
    type = ACGBPoly
    variable = gr18
    mob_name = GBMobility
  [../]
  [./gr19_dt]
    type = TimeDerivative
    variable = gr19
  [../]
  [./gr19_int]
    type = ACInterface
    variable = gr19
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr19_bulk]
    type = ACGBPoly
    variable = gr19
    mob_name = GBMobility
  [../]
[]

[BCs]
  [./Periodic]
    [./all]
      auto_direction = 'x y'
    [../]
  [../]
[]

[Materials]
  [./gb_evolution]
    type = GBEvolution
    T = 450
    wGB = 0.625
    GBmob0 = 2.5e-6
    Q0 = 0.23
    GBenergy = 0.708
  [../]
  [./kappa]
    type = GenericConstantMaterial
    prop_names = 'kappa_op'
    prop_values = '0.5'
  [../]
[]

[Postprocessors]
  [./num_dofs]
    type = NumDOFs
  [../]
[]

[Executioner]
  type = Transient
  scheme = 'bdf2'
  solve_type = 'NEWTON'
  petsc_options_iname = '-pc_type -pc_hypre_type'
  petsc_options_value = 'hypre boomeramg'
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  start_time = 0.0
  end_time = 5000
  dtmin = 1e-3
  dtmax = 50
  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 1
    optimal_iterations = 7
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
  [../]
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
[]
