# 2D polycrystalline grain growth with GBEvolution and PolycrystalVoronoi
# 100 grains, T = 500 K, periodic square domain, adaptive time stepping and adaptive mesh
# Length unit: nm, time unit: ns (length_scale = time_scale = 1e-9)

[GlobalParams]
  op_num = 8
  var_name_base = gr
[]

[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 50
  ny = 50
  xmin = 0
  xmax = 1000
  ymin = 0
  ymax = 1000
  elem_type = QUAD4
[]

[UserObjects]
  [voronoi]
    type = PolycrystalVoronoi
    grain_num = 100
    rand_seed = 10
    coloring_algorithm = bt
  []
  [grain_tracker]
    type = GrainTracker
    threshold = 0.2
    connecting_threshold = 0.08
    compute_halo_maps = true
    flood_entity_type = elemental
    polycrystal_ic_uo = voronoi
    verbose = true
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalColoringIC]
      polycrystal_ic_uo = voronoi
    []
  []
[]

[Variables]
  [PolycrystalVariables]
  []
[]

[AuxVariables]
  [bnds]
    order = FIRST
    family = LAGRANGE
  []
  [unique_grains]
    order = CONSTANT
    family = MONOMIAL
  []
  [var_indices]
    order = CONSTANT
    family = MONOMIAL
  []
[]

[Kernels]
  [PolycrystalKernel]
  []
[]

[AuxKernels]
  [bnds_aux]
    type = BndsCalcAux
    variable = bnds
    execute_on = 'initial timestep_end'
  []
  [unique_grains]
    type = FeatureFloodCountAux
    variable = unique_grains
    flood_counter = grain_tracker
    field_display = UNIQUE_REGION
    execute_on = 'initial timestep_end'
  []
  [var_indices]
    type = FeatureFloodCountAux
    variable = var_indices
    flood_counter = grain_tracker
    field_display = VARIABLE_COLORING
    execute_on = 'initial timestep_end'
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
  [Copper]
    type = GBEvolution
    T = 500 # K
    wGB = 40 # nm
    GBmob0 = 2.5e-6 # m^4/(J*s)
    Q = 0.23 # eV
    GBenergy = 0.708 # J/m^2
    molar_volume_value = 7.11e-6 # m^3/mol
    length_scale = 1e-9
    time_scale = 1e-9
  []
[]

[Postprocessors]
  [n_elements]
    type = NumElements
    execute_on = 'initial timestep_end'
  []
  [n_nodes]
    type = NumNodes
    execute_on = 'initial timestep_end'
  []
  [dofs]
    type = NumDOFs
  []
  [num_grains]
    type = GrainTracker
    execute_on = 'initial timestep_end'
  []
  [dt]
    type = TimestepSize
  []
  [avg_grain_area]
    type = ElementIntegralVariablePostprocessor
    variable = bnds
    execute_on = 'initial timestep_end'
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
  solve_type = PJFNK
  petsc_options_iname = '-pc_type -pc_hypre_type -ksp_gmres_restart -pc_hypre_boomeramg_strong_threshold -pc_hypre_boomeramg_coarsen_type -pc_hypre_boomeramg_agg_nl'
  petsc_options_value = 'hypre boomeramg 31 0.7 Falgout 4'
  l_max_its = 30
  l_tol = 1e-4
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  start_time = 0.0
  end_time = 4000
  num_steps = 100
  dtmin = 1e-3
  dtmax = 200

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 10
    cutback_factor = 0.8
    growth_factor = 1.2
    optimal_iterations = 8
    iteration_window = 2
  []

  [Adaptivity]
    initial_adaptivity = 2
    refine_fraction = 0.7
    coarsen_fraction = 0.1
    max_h_level = 2
  []
[]

[Outputs]
  execute_on = 'initial timestep_end'
  perf_graph = true
  [exodus]
    type = Exodus
    interval = 5
  []
  [csv]
    type = CSV
  []
  [console]
    type = Console
    max_rows = 20
  []
[]