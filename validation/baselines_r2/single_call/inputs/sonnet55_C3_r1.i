[GlobalParams]
  op_num = 8
  var_name_base = gr
[]

[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 40
  ny = 40
  xmin = 0
  xmax = 1000
  ymin = 0
  ymax = 1000
  elem_type = QUAD4
[]

[UserObjects]
  [voronoi]
    type = PolycrystalVoronoi
    grain_num = 50
    rand_seed = 10
    coloring_algorithm = jp
  []
  [grain_tracker]
    type = GrainTracker
    threshold = 0.1
    connecting_threshold = 0.05
    compute_halo_maps = true
    flood_entity_type = ELEMENTAL
    polycrystal_ic_uo = voronoi
    remap_grains = true
  []
[]

[Variables]
  [PolycrystalVariables]
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalColoringIC]
      polycrystal_ic_uo = voronoi
    []
  []
[]

[AuxVariables]
  [bnds]
    order = FIRST
    family = LAGRANGE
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
[]

[BCs]
  [Periodic]
    [all]
      auto_direction = 'x y'
    []
  []
[]

[Materials]
  [CuGrGr]
    type = GBEvolution
    T = 500
    wGB = 15
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    molar_volume = 7.11e-6
    length_scale = 1e-9
    time_scale = 1e-9
  []
[]

[Postprocessors]
  [dt]
    type = TimestepSize
  []
  [n_elements]
    type = NumElements
  []
  [n_dofs]
    type = NumDOFs
  []
  [avg_bnds]
    type = ElementAverageValue
    variable = bnds
  []
  [grain_count]
    type = GrainTrackerGrainCount
    grain_tracker = grain_tracker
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
  scheme = bdf2
  solve_type = PJFNK
  petsc_options_iname = '-pc_type -pc_hypre_type -ksp_gmres_restart -mat_mffd_type'
  petsc_options_value = 'hypre boomeramg 31 ds'
  l_tol = 1e-4
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  start_time = 0.0
  end_time = 4000
  num_steps = 300
  dtmin = 1e-3
  dtmax = 200
  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 1.0
    cutback_factor = 0.8
    growth_factor = 1.25
    optimal_iterations = 6
    iteration_window = 2
  []
  [Adaptivity]
    initial_adaptivity = 2
    refine_fraction = 0.7
    coarsen_fraction = 0.1
    max_h_level = 2
  []
[]

[Adaptivity]
  marker = error_frac
  initial_marker = error_frac
  initial_steps = 2
  max_h_level = 2
  cycles_per_step = 1
  [Indicators]
    [bnds_jump]
      type = GradientJumpIndicator
      variable = bnds
    []
  []
  [Markers]
    [error_frac]
      type = ErrorFractionMarker
      indicator = bnds_jump
      refine = 0.7
      coarsen = 0.1
    []
  []
[]

[Outputs]
  exodus = true
  csv = true
  perf_graph = true
  [console]
    type = Console
    max_rows = 20
  []
[]