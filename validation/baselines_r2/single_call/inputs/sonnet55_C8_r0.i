# 2D polycrystalline grain growth: GBEvolution + PolycrystalVoronoi
# 100 grains, T = 525 K, periodic square domain, adaptive time stepping and mesh adaptivity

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

[GlobalParams]
  op_num = 8
  var_name_base = gr
[]

[Variables]
  [PolycrystalVariables]
  []
[]

[UserObjects]
  [voronoi]
    type = PolycrystalVoronoi
    grain_num = 100
    rand_seed = 10
    coloring_algorithm = jp
  []
  [grain_tracker]
    type = GrainTracker
    threshold = 0.1
    connecting_threshold = 0.05
    compute_halo_maps = true
    flood_entity_type = ELEMENTAL
    remap_grains = true
    polycrystal_ic_uo = voronoi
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
  [BndsCalc]
    type = BndsCalcAux
    variable = bnds
    execute_on = 'initial timestep_end'
  []
[]

[BCs]
  [Periodic]
    [All]
      auto_direction = 'x y'
    []
  []
[]

[Materials]
  [CuGrGr]
    type = GBEvolution
    T = 525 # K
    wGB = 15 # nm
    GBmob0 = 2.5e-6 # m^4/(J*s)
    Q = 0.23 # eV
    GBenergy = 0.708 # J/m^2
    molar_volume = 7.11e-6 # m^3/mol
    length_scale = 1e-9
    time_scale = 1e-9
  []
[]

[Postprocessors]
  [dofs]
    type = NumDOFs
  []
  [dt]
    type = TimestepSize
  []
  [n_elements]
    type = NumElems
    execute_on = 'initial timestep_end'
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
  num_steps = 1000

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 10
    cutback_factor = 0.8
    growth_factor = 1.5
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

[Outputs]
  exodus = true
  csv = true
  perf_graph = true
[]