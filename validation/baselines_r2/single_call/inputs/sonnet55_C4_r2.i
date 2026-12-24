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

[GlobalParams]
  op_num = 8
  var_name_base = gr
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
    threshold = 0.2
    connecting_threshold = 0.08
    compute_halo_maps = true
    flood_entity_type = ELEMENTAL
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

[Modules]
  [PhaseField]
    [GrainGrowth]
    []
  []
[]

[AuxVariables]
  [bnds]
    order = FIRST
    family = LAGRANGE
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
    [All]
      auto_direction = 'x y'
    []
  []
[]

[Materials]
  [GBEvolution_material]
    type = GBEvolution
    T = 525            # K
    wGB = 60           # nm
    GBmob0 = 2.5e-6    # m^4/(J s)
    Q = 0.23           # eV
    GBenergy = 0.708   # J/m^2
    molar_volume = 7.11e-6 # m^3/mol
    length_scale = 1e-9
    time_scale = 1e-9
  []
[]

[Postprocessors]
  [dt]
    type = TimestepSize
  []
  [bnds_average]
    type = ElementAverageValue
    variable = bnds
  []
  [num_dofs]
    type = NumDOFs
  []
  [num_nonlinear_its]
    type = NumNonlinearIterations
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

  petsc_options_iname = '-pc_type -ksp_gmres_restart -sub_ksp_type -sub_pc_type -pc_asm_overlap'
  petsc_options_value = 'asm      31                  preonly       lu           1'

  l_max_its = 30
  l_tol = 1.0e-4
  nl_max_its = 20
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10

  start_time = 0.0
  end_time = 4000
  num_steps = 200

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 10
    cutback_factor = 0.8
    growth_factor = 1.5
    optimal_iterations = 8
    iteration_window = 2
    linear_iteration_ratio = 100
  []
  dtmin = 1e-3
  dtmax = 200
[]

[Outputs]
  perf_graph = true
  csv = true
  [exodus]
    type = Exodus
    interval = 5
  []
[]