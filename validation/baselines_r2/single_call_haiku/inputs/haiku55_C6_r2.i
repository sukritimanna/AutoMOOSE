
[Mesh]
  [gen]
    type = GeneratedMesh
    dim = 2
    nx = 200
    ny = 200
    xmax = 1000
    ymax = 1000
  []
[]

[GlobalParams]
  op_num = 25
  var_name_base = gr
  int_width = 6
[]

[Variables]
  [PolycrystalVariables]
    type = PolycrystalVariablesAction
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalVoronoiIC]
      type = PolycrystalVoronoi
      grain_num = 100
      rand_seed = 10
    []
  []
[]

[AuxVariables]
  [bnds]
    order = FIRST
    family = LAGRANGE
  []
  [unique_grains]
    order = FIRST
    family = LAGRANGE
  []
  [var_indices]
    order = FIRST
    family = MONOMIAL
  []
  [centroids]
    order = FIRST
    family = MONOMIAL
  []
[]

[AuxKernels]
  [BndsCalc]
    type = BndsCalcAux
    variable = bnds
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24'
  []
  [UniqueGrains]
    type = FeatureFloodCountAux
    variable = unique_grains
    flood_counter = grain_tracker
    field_display = UNIQUE_REGION
    execute_on = 'initial timestep_end'
  []
  [VarIndices]
    type = FeatureFloodCountAux
    variable = var_indices
    flood_counter = grain_tracker
    field_display = VARIABLE_COLORING
    execute_on = 'initial timestep_end'
  []
  [Centroids]
    type = FeatureFloodCountAux
    variable = centroids
    flood_counter = grain_tracker
    field_display = CENTROID
    execute_on = 'initial timestep_end'
  []
[]

[UserObjects]
  [grain_tracker]
    type = GrainTracker
    threshold = 0.2
    connecting_threshold = 0.05
    compute_halos = false
    execute_on = 'initial timestep_end'
  []
  [euler_angle_provider]
    type = PolycrystalUserObjectBase
  []
[]

[Kernels]
  [PolycrystalKernel]
    op_num = 25
    var_name_base = gr
  []
[]

[Materials]
  [GBEvolution]
    type = GBEvolution
    T = 500
    wGB = 60
    GBmob0 = 2.5e-6
    Q0 = 0
    GBenergy = 0.708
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
  scheme = 'implicit-euler'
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
  dtmin = 1.0e-4
  dtmax = 50
  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.5
    optimal_iterations = 7
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.7
    linear_iteration_ratio = 100
  []
[]

[Outputs]
  print_linear_residuals = false
  [exodus]
    type = Exodus
    execute_on = 'initial timestep_end'
  []
  [console]
    type = Console
    max_rows = 10
  []
[]
