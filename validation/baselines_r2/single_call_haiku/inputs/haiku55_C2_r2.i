[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 128
  ny = 128
  xmax = 1000
  ymax = 1000
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 20
  var_name_base = gr
  length_scale = 1.0e-9
  time_scale = 1.0e-9
  rand_seed = 12345
[]

[UserObjects]
  [./voronoi]
    type = PolycrystalVoronoi
    grain_num = 20
    rand_seed = 12345
    execute_on = 'initial'
  [../]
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

[ICs]
  [./gr0_ic]
    type = PolycrystalOrderParameterIC
    variable = gr0
    op_index = 0
    polycrystal_ic_uo = voronoi
  [../]
  [./gr1_ic]
    type = PolycrystalOrderParameterIC
    variable = gr1
    op_index = 1
    polycrystal_ic_uo = voronoi
  [../]
  [./gr2_ic]
    type = PolycrystalOrderParameterIC
    variable = gr2
    op_index = 2
    polycrystal_ic_uo = voronoi
  [../]
  [./gr3_ic]
    type = PolycrystalOrderParameterIC
    variable = gr3
    op_index = 3
    polycrystal_ic_uo = voronoi
  [../]
  [./gr4_ic]
    type = PolycrystalOrderParameterIC
    variable = gr4
    op_index = 4
    polycrystal_ic_uo = voronoi
  [../]
  [./gr5_ic]
    type = PolycrystalOrderParameterIC
    variable = gr5
    op_index = 5
    polycrystal_ic_uo = voronoi
  [../]
  [./gr6_ic]
    type = PolycrystalOrderParameterIC
    variable = gr6
    op_index = 6
    polycrystal_ic_uo = voronoi
  [../]
  [./gr7_ic]
    type = PolycrystalOrderParameterIC
    variable = gr7
    op_index = 7
    polycrystal_ic_uo = voronoi
  [../]
  [./gr8_ic]
    type = PolycrystalOrderParameterIC
    variable = gr8
    op_index = 8
    polycrystal_ic_uo = voronoi
  [../]
  [./gr9_ic]
    type = PolycrystalOrderParameterIC
    variable = gr9
    op_index = 9
    polycrystal_ic_uo = voronoi
  [../]
  [./gr10_ic]
    type = PolycrystalOrderParameterIC
    variable = gr10
    op_index = 10
    polycrystal_ic_uo = voronoi
  [../]
  [./gr11_ic]
    type = PolycrystalOrderParameterIC
    variable = gr11
    op_index = 11
    polycrystal_ic_uo = voronoi
  [../]
  [./gr12_ic]
    type = PolycrystalOrderParameterIC
    variable = gr12
    op_index = 12
    polycrystal_ic_uo = voronoi
  [../]
  [./gr13_ic]
    type = PolycrystalOrderParameterIC
    variable = gr13
    op_index = 13
    polycrystal_ic_uo = voronoi
  [../]
  [./gr14_ic]
    type = PolycrystalOrderParameterIC
    variable = gr14
    op_index = 14
    polycrystal_ic_uo = voronoi
  [../]
  [./gr15_ic]
    type = PolycrystalOrderParameterIC
    variable = gr15
    op_index = 15
    polycrystal_ic_uo = voronoi
  [../]
  [./gr16_ic]
    type = PolycrystalOrderParameterIC
    variable = gr16
    op_index = 16
    polycrystal_ic_uo = voronoi
  [../]
  [./gr17_ic]
    type = PolycrystalOrderParameterIC
    variable = gr17
    op_index = 17
    polycrystal_ic_uo = voronoi
  [../]
  [./gr18_ic]
    type = PolycrystalOrderParameterIC
    variable = gr18
    op_index = 18
    polycrystal_ic_uo = voronoi
  [../]
  [./gr19_ic]
    type = PolycrystalOrderParameterIC
    variable = gr19
    op_index = 19
    polycrystal_ic_uo = voronoi
  [../]
[]

[Kernels]
  [./gr0_dt]
    type = TimeDerivative
    variable = gr0
  [../]
  [./gr0_gb]
    type = ACGBPoly
    variable = gr0
    mob_name = GBMobility
  [../]
  [./gr0_int]
    type = ACInterface
    variable = gr0
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr1_dt]
    type = TimeDerivative
    variable = gr1
  [../]
  [./gr1_gb]
    type = ACGBPoly
    variable = gr1
    mob_name = GBMobility
  [../]
  [./gr1_int]
    type = ACInterface
    variable = gr1
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr2_dt]
    type = TimeDerivative
    variable = gr2
  [../]
  [./gr2_gb]
    type = ACGBPoly
    variable = gr2
    mob_name = GBMobility
  [../]
  [./gr2_int]
    type = ACInterface
    variable = gr2
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr3_dt]
    type = TimeDerivative
    variable = gr3
  [../]
  [./gr3_gb]
    type = ACGBPoly
    variable = gr3
    mob_name = GBMobility
  [../]
  [./gr3_int]
    type = ACInterface
    variable = gr3
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr4_dt]
    type = TimeDerivative
    variable = gr4
  [../]
  [./gr4_gb]
    type = ACGBPoly
    variable = gr4
    mob_name = GBMobility
  [../]
  [./gr4_int]
    type = ACInterface
    variable = gr4
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr5_dt]
    type = TimeDerivative
    variable = gr5
  [../]
  [./gr5_gb]
    type = ACGBPoly
    variable = gr5
    mob_name = GBMobility
  [../]
  [./gr5_int]
    type = ACInterface
    variable = gr5
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr6_dt]
    type = TimeDerivative
    variable = gr6
  [../]
  [./gr6_gb]
    type = ACGBPoly
    variable = gr6
    mob_name = GBMobility
  [../]
  [./gr6_int]
    type = ACInterface
    variable = gr6
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr7_dt]
    type = TimeDerivative
    variable = gr7
  [../]
  [./gr7_gb]
    type = ACGBPoly
    variable = gr7
    mob_name = GBMobility
  [../]
  [./gr7_int]
    type = ACInterface
    variable = gr7
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr8_dt]
    type = TimeDerivative
    variable = gr8
  [../]
  [./gr8_gb]
    type = ACGBPoly
    variable = gr8
    mob_name = GBMobility
  [../]
  [./gr8_int]
    type = ACInterface
    variable = gr8
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr9_dt]
    type = TimeDerivative
    variable = gr9
  [../]
  [./gr9_gb]
    type = ACGBPoly
    variable = gr9
    mob_name = GBMobility
  [../]
  [./gr9_int]
    type = ACInterface
    variable = gr9
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr10_dt]
    type = TimeDerivative
    variable = gr10
  [../]
  [./gr10_gb]
    type = ACGBPoly
    variable = gr10
    mob_name = GBMobility
  [../]
  [./gr10_int]
    type = ACInterface
    variable = gr10
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr11_dt]
    type = TimeDerivative
    variable = gr11
  [../]
  [./gr11_gb]
    type = ACGBPoly
    variable = gr11
    mob_name = GBMobility
  [../]
  [./gr11_int]
    type = ACInterface
    variable = gr11
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr12_dt]
    type = TimeDerivative
    variable = gr12
  [../]
  [./gr12_gb]
    type = ACGBPoly
    variable = gr12
    mob_name = GBMobility
  [../]
  [./gr12_int]
    type = ACInterface
    variable = gr12
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr13_dt]
    type = TimeDerivative
    variable = gr13
  [../]
  [./gr13_gb]
    type = ACGBPoly
    variable = gr13
    mob_name = GBMobility
  [../]
  [./gr13_int]
    type = ACInterface
    variable = gr13
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr14_dt]
    type = TimeDerivative
    variable = gr14
  [../]
  [./gr14_gb]
    type = ACGBPoly
    variable = gr14
    mob_name = GBMobility
  [../]
  [./gr14_int]
    type = ACInterface
    variable = gr14
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr15_dt]
    type = TimeDerivative
    variable = gr15
  [../]
  [./gr15_gb]
    type = ACGBPoly
    variable = gr15
    mob_name = GBMobility
  [../]
  [./gr15_int]
    type = ACInterface
    variable = gr15
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr16_dt]
    type = TimeDerivative
    variable = gr16
  [../]
  [./gr16_gb]
    type = ACGBPoly
    variable = gr16
    mob_name = GBMobility
  [../]
  [./gr16_int]
    type = ACInterface
    variable = gr16
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr17_dt]
    type = TimeDerivative
    variable = gr17
  [../]
  [./gr17_gb]
    type = ACGBPoly
    variable = gr17
    mob_name = GBMobility
  [../]
  [./gr17_int]
    type = ACInterface
    variable = gr17
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr18_dt]
    type = TimeDerivative
    variable = gr18
  [../]
  [./gr18_gb]
    type = ACGBPoly
    variable = gr18
    mob_name = GBMobility
  [../]
  [./gr18_int]
    type = ACInterface
    variable = gr18
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./gr19_dt]
    type = TimeDerivative
    variable = gr19
  [../]
  [./gr19_gb]
    type = ACGBPoly
    variable = gr19
    mob_name = GBMobility
  [../]
  [./gr19_int]
    type = ACInterface
    variable = gr19
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
[]

[Materials]
  [./GBEvolution]
    type = GBEvolution
    T = 475
    wGB = 60
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    block = 0
  [../]
  [./kappa_material]
    type = GenericConstantMaterial
    prop_names = 'kappa_op'
    prop_values = '2.0e-8'
  [../]
[]

[BCs]
  [./Periodic]
    [./all]
      auto_direction = 'x y'
    [../]
  [../]
[]

[Postprocessors]
  [./num_grains_area]
    type = ElementIntegralVariablePostprocessor
    variable = gr0
    execute_on = 'initial timestep_end'
  [../]
  [./dt]
    type = TimestepSize
    execute_on = 'initial timestep_end'
  [../]
[]

[Executioner]
  type = Transient
  scheme = 'bdf2'
  solve_type = 'NEWTON'
  petsc_options_iname = '-pc_type -pc_hypre_type'
  petsc_options_value = 'hypre boomeramg'
  l_max_its = 30
  l_tol = 1.0e-4
  nl_max_its = 20
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10
  start_time = 0.0
  end_time = 5000
  num_steps = 100000
  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 1.0
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.8
    cutback_factor_at_failure = 0.5
    dt_min = 1.0e-3
    dt_max = 50
  [../]
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
  [./console]
    type = Console
    max_rows = 10
  [../]
[]