
[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 128
  ny = 128
  xmax = 1024
  ymax = 1024
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 20
  var_name_base = gr
  T = 475
  wGB = 6
  GBmob0 = 2.5e-6
  Q = 0.23
  GBenergy = 0.708
  length_scale = 1.0e-9
  time_scale = 1.0e-9
[]

[Problem]
  type = FEProblem
  coord_type = XYZ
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
  [PolycrystalICs]
    [./PolycrystalVoronoi]
      op_num = 20
      var_name_base = gr
      grain_num = 20
      rand_seed = 12345
    [../]
  [../]
[]

[AuxVariables]
  [./bnds]
    order = FIRST
    family = LAGRANGE
  [../]
  [./unique_grains]
    order = FIRST
    family = LAGRANGE
  [../]
  [./var_indices]
    order = FIRST
    family = MONOMIAL
  [../]
  [./centers]
    order = FIRST
    family = MONOMIAL
  [../]
[]

[AuxKernels]
  [./bnds_aux]
    type = BndsCalcAux
    variable = bnds
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    execute_on = 'initial timestep_end'
  [../]
  [./unique_grains_aux]
    type = FeatureFloodCountAux
    variable = unique_grains
    flood_counter = ffc
    field_display = UNIQUE_REGION
    execute_on = 'initial timestep_end'
  [../]
  [./var_indices_aux]
    type = FeatureFloodCountAux
    variable = var_indices
    flood_counter = ffc
    field_display = VARIABLE_COLORING
    execute_on = 'initial timestep_end'
  [../]
  [./centers_aux]
    type = FeatureFloodCountAux
    variable = centers
    flood_counter = ffc
    field_display = CENTROID
    execute_on = 'initial timestep_end'
  [../]
[]

[UserObjects]
  [./ffc]
    type = GrainTracker
    threshold = 0.2
    connecting_threshold = 0.05
    compute_var_to_feature_map = true
    execute_on = 'initial timestep_end'
  [../]
[]

[Kernels]
  [PolycrystalKernel]
  []
[]

[BCs]
  [Periodic]
    [all]
      auto_direction = 'x y'
    []
  []
[]

[Materials]
  [./GBEvolution]
    type = GBEvolution
    T = 475
    wGB = 6
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    block = 0
  [../]
  [./GBDefinition]
    type = GBDefinition
    op_num = 20
    var_name_base = gr
    grain_boundary_energy = 0.708
    GBmob0 = 2.5e-6
    Q = 0.23
  [../]
[]

[Postprocessors]
  [./num_grains]
    type = FeatureFloodCount
    flood_counter = ffc
    execute_on = 'initial timestep_end'
  [../]
  [./total_free_energy]
    type = ElementIntegralVariablePostprocessor
    variable = bnds
    execute_on = 'initial timestep_end'
  [../]
  [./dt]
    type = TimestepSize
    execute_on = 'initial timestep_end'
  [../]
[]

[Preconditioning]
  [./SMP]
    type = SMP
    full = true
  [../]
[]

[Executioner]
  type = Transient
  scheme = 'implicit-euler'
  solve_type = NEWTON
  petsc_options_iname = '-pc_type -ksp_gmres_restart -pc_hypre_type'
  petsc_options_value = 'hypre boomeramg 31'
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10
  start_time = 0.0
  end_time = 5000
  dtmin = 1.0e-4
  dtmax = 50
  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.5
    optimal_iterations = 7
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.7
    linear_iteration_ratio = 100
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
