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

[Modules]
  [PhaseField]
    [GrainGrowth]
    []
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalVoronoi]
      grain_num = 100
      rand_seed = 105
      coloring_algorithm = jp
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
  [Copper]
    type = GBEvolution
    T = 525 # K
    wGB = 30 # nm
    GBmob0 = 2.5e-6 # m^4/(J*s)
    Q = 0.23 # eV
    GBenergy = 0.708 # J/m^2
    molar_volume = 7.11e-6 # m^3/mol
    length_scale = 1.0e-9
    time_scale = 1.0e-9
  []
[]

[Postprocessors]
  [dt]
    type = TimestepSize
  []
  [n_dofs]
    type = NumDOFs
  []
  [n_elements]
    type = NumElements
  []
  [avg_bnds]
    type = ElementAverageValue
    variable = bnds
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
  petsc_options_iname = '-pc_type -pc_asm_overlap -sub_pc_type -ksp_gmres_restart -pc_factor_levels'
  petsc_options_value = 'asm      2               ilu          31                 2'
  l_tol = 1.0e-4
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10
  start_time = 0.0
  end_time = 4000
  num_steps = 400
  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 10
    cutback_factor = 0.8
    growth_factor = 1.25
    optimal_iterations = 6
    iteration_window = 2
    linear_iteration_ratio = 100
  []
[]

[Outputs]
  perf_graph = true
  csv = true
  [exodus]
    type = Exodus
    interval = 5
  []
[]