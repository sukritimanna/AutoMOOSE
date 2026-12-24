# 2D polycrystalline grain growth: GBEvolution + PolycrystalVoronoi
# 20 grains, T = 475 K, periodic square domain, adaptive time stepping

[GlobalParams]
  op_num = 8
  var_name_base = gr
[]

[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 100
  ny = 100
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
    polycrystal_ic_uo = voronoi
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
    [all]
      auto_direction = 'x y'
    []
  []
[]

[Materials]
  [CuGrGr]
    type = GBEvolution
    T = 475            # K
    wGB = 14           # nm
    GBmob0 = 2.5e-6    # m^4/(J*s)
    Q = 0.23           # eV
    GBenergy = 0.708   # J/m^2
    molar_volume = 7.11e-6
    length_scale = 1.0e-9
    time_scale = 1.0e-9
  []
[]

[Postprocessors]
  [dt]
    type = TimestepSize
  []
  [n_nodes]
    type = NumNodes
  []
  [bnds_avg]
    type = ElementAverageValue
    variable = bnds
  []
  [free_energy]
    type = ElementIntegralMaterialProperty
    mat_prop = F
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
  petsc_options_iname = '-pc_type -pc_hypre_type -ksp_gmres_restart -pc_hypre_boomeramg_strong_threshold'
  petsc_options_value = 'hypre boomeramg 31 0.7'

  l_tol = 1.0e-4
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10

  start_time = 0.0
  end_time = 20000.0
  num_steps = 300
  dtmin = 1.0e-3
  dtmax = 500.0

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 10.0
    cutback_factor = 0.8
    growth_factor = 1.25
    optimal_iterations = 8
    iteration_window = 2
    linear_iteration_ratio = 100
  []
[]

[Outputs]
  execute_on = 'initial timestep_end'
  exodus = true
  csv = true
  perf_graph = true
[]