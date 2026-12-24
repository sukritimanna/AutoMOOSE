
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
  op_num = 50
  var_name_base = gr
  op_num_order = 0
[]

[Variables]
  [./PolycrystalVariables]
  [../]
[]

[ICs]
  [./PolycrystalICs]
    [./PolycrystalVoronoi]
      grain_num = 50
      rand_seed = 10
      coloring_algorithm = jp
    [../]
  [../]
[]

[BCs]
  [./Periodic]
    [./all]
      auto_direction = 'x y'
    [../]
  [../]
[]

[AuxVariables]
  [./bnds]
    order = FIRST
    family = LAGRANGE
  [../]
  [./unique_grains]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./var_indices]
    order = CONSTANT
    family = MONOMIAL
  [../]
  [./centroids]
    order = FIRST
    family = LAGRANGE
  [../]
[]

[AuxKernels]
  [./bnds_aux]
    type = BndsCalcAux
    variable = bnds
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
    execute_on = 'initial timestep_end'
  [../]
  [./unique_grains_aux]
    type = FeatureFloodCountAux
    variable = unique_grains
    flood_counter = grain_counter
    field_display = UNIQUE_REGION
    execute_on = 'initial timestep_end'
  [../]
  [./var_indices_aux]
    type = FeatureFloodCountAux
    variable = var_indices
    flood_counter = grain_counter
    field_display = VARIABLE_COLORING
    execute_on = 'initial timestep_end'
  [../]
  [./centroids_aux]
    type = FeatureFloodCountAux
    variable = centroids
    flood_counter = grain_counter
    field_display = CENTROID
    execute_on = 'initial timestep_end'
  [../]
[]

[Kernels]
  [./PolycrystalKernel]
  [../]
[]

[UserObjects]
  [./grain_counter]
    type = GrainTracker
    threshold = 0.2
    connecting_threshold = 0.05
    compute_var_to_feature_map = true
    execute_on = 'initial timestep_begin'
  [../]
  [./euler_angle_provider]
    type = ElementPropertyReadFile
    prop_file_name = ''
    nprop = 0
    read_type = element
    execute_on = 'initial'
  [../]
[]

[Materials]
  [./GBEvolution]
    type = GBEvolution
    T = 500
    wGB = 60
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    block = 0
  [../]
[]

[Postprocessors]
  [./num_grains]
    type = ElementIntegralVariablePostprocessor
    variable = unique_grains
    execute_on = 'initial timestep_end'
  [../]
  [./total_area]
    type = VolumePostprocessor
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
  solve_type = 'PJFNK'
  petsc_options_iname = '-pc_type -ksp_gmres_restart -pc_hypre_type'
  petsc_options_value = 'hypre boomeramg 31'
  l_max_its = 30
  l_tol = 1.0e-4
  nl_max_its = 20
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10
  start_time = 0.0
  end_time = 5000
  dtmin = 1e-3
  dtmax = 50
  dt = 1
  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 1
    cutback_factor = 0.8
    growth_factor = 1.2
    optimal_iterations = 8
    iteration_window = 2
  [../]
  [./Quadrature]
    order = FIFTH
    side_order = SEVENTH
  [../]
[]

[Outputs]
  print_linear_residuals = false
  perf_graph = true
  [./exodus]
    type = Exodus
    time_step_interval = 10
  [../]
  [./console]
    type = Console
    max_rows = 10
  [../]
  [./csv]
    type = CSV
  [../]
[]
