
[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 100
  ny = 100
  xmax = 100
  ymax = 100
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 5
  var_name_base = gr
  int_width = 1.0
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
[]

[ICs]
  [./gr0_ic]
    type = PolycrystalVoronoi
    variable = gr0
    numgrains = 100
    rand_seed = 12345
  [../]
  [./gr1_ic]
    type = PolycrystalVoronoi
    variable = gr1
    numgrains = 100
    rand_seed = 12345
  [../]
  [./gr2_ic]
    type = PolycrystalVoronoi
    variable = gr2
    numgrains = 100
    rand_seed = 12345
  [../]
  [./gr3_ic]
    type = PolycrystalVoronoi
    variable = gr3
    numgrains = 100
    rand_seed = 12345
  [../]
  [./gr4_ic]
    type = PolycrystalVoronoi
    variable = gr4
    numgrains = 100
    rand_seed = 12345
  [../]
[]

[AuxVariables]
  [./bnds]
    order = FIRST
    family = LAGRANGE
  [../]
[]

[AuxKernels]
  [./bnds_aux]
    type = BndsCalc
    variable = bnds
    v = 'gr0 gr1 gr2 gr3 gr4'
    op_num = 5
    var_name_base = gr
  [../]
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
  [../]
  [./gr0_gb]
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
  [../]
  [./gr1_gb]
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
  [../]
  [./gr2_gb]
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
  [../]
  [./gr3_gb]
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
  [../]
  [./gr4_gb]
    type = ACGBPoly
    variable = gr4
    mob_name = GBMobility
  [../]
[]

[BCs]
  [./periodic_gr0]
    type = PeriodicBC
    variable = gr0
    auto_direction = 'x y'
  [../]
  [./periodic_gr1]
    type = PeriodicBC
    variable = gr1
    auto_direction = 'x y'
  [../]
  [./periodic_gr2]
    type = PeriodicBC
    variable = gr2
    auto_direction = 'x y'
  [../]
  [./periodic_gr3]
    type = PeriodicBC
    variable = gr3
    auto_direction = 'x y'
  [../]
  [./periodic_gr4]
    type = PeriodicBC
    variable = gr4
    auto_direction = 'x y'
  [../]
[]

[Materials]
  [./gb_evolution]
    type = GBEvolution
    T = 525            # Temperature in K
    wGB = 6            # Interface width parameter
    GBmobility = 2.5e-6
    GBenergy = 0.708   # J/m^2
    op_num = 5
    var_name_base = gr
  [../]
[]

[Postprocessors]
  [./dt]
    type = TimestepSize
  [../]
  [./num_dofs]
    type = NumDOF
  [../]
  [./gr0_integral]
    type = ElementIntegralVariablePostprocessor
    variable = gr0
  [../]
[]

[Preconditioning]
  [./smp]
    type = SMP
    full = true
  [../]
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = PJFNK
  petsc_options_iname = '-pc_type'
  petsc_options_value = 'asm'
  l_max_its = 30
  l_tol = 1.0e-4
  nl_max_its = 20
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10
  start_time = 0.0
  end_time = 500
  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    optimal_iterations = 7
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.8
    cutback_factor_at_failure = 0.5
  [../]
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
[]
