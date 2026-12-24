# 2D polycrystalline grain growth: GBEvolution + PolycrystalVoronoi
# 20 grains, T = 475 K, periodic square domain, adaptive time stepping and mesh adaptivity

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

[Variables]
  [PolycrystalVariables]
  []
[]

[UserObjects]
  [voronoi]
    type = PolycrystalVoronoi
    grain_num = 20
    rand_seed = 10
    coloring_algorithm = jp
  []
  [grain_tracker]
    type = GrainTracker
    threshold = 0.2
    connecting_threshold = 0.08
    compute_halo_maps = true
    flood_entity_type = ELEMENTAL
    remap_grains = true
    verbosity_level = 1
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalColoringIC]
      polycrystal_ic_uo = voronoi
    []
  []
[]

[BCs]
  [Periodic]
    [All]
      auto_direction = 'x y'
    []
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
[]

[Kernels]
  [PolycrystalKernel]
  []
[]

[AuxKernels]
  [BndsCalc]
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
[]

[Materials]
  [CuGrGr]
    type = GBEvolution
    T = 475 # K
    wGB = 60 # nm
    GBmob0 = 2.5e-6 # m^4/(J*s)
    Q = 0.23 # eV
    GBenergy = 0.708 # J/m^2
    molar_volume = 7.11e-6 # m^3/mol
    length_scale = 1e-9
    time_scale = 1e-9
  []
[]

[Postprocessors]
  [dt]
    type = TimestepSize
  []
  [n_dofs]
    type = NumDOFs
  []
  [avg_bnds]
    type = ElementAverageValue
    variable = bnds
  []
  [n_elements]
    type = NumElements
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
  petsc_options_iname = '-pc_type -pc_asm_overlap -sub_pc_type -ksp_type -ksp_gmres_restart'
  petsc_options_value = 'asm      1                lu           gmres     31'

  l_tol = 1e-4
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10

  start_time = 0.0
  end_time = 4000.0
  num_steps = 400

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 20
    cutback_factor = 0.8
    growth_factor = 1.25
    optimal_iterations = 6
    iteration_window = 2
  []

  [Adaptivity]
    initial_adaptivity = 2
    refine_fraction = 0.7
    coarsen_fraction = 0.1
    max_h_level = 3
  []
[]

[Outputs]
  execute_on = 'initial timestep_end'
  exodus = true
  csv = true
  perf_graph = true
[]