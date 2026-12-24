[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 20
  ny = 20
  xmin = 0
  xmax = 1000
  ymin = 0
  ymax = 1000
  elem_type = QUAD4
  uniform_refine = 2
[]

[GlobalParams]
  op_num = 8
  var_name_base = gr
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
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalVoronoi]
      grain_num = 20
      rand_seed = 105
      coloring_algorithm = jp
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

[Materials]
  [CuGrGr]
    type = GBEvolution
    T = 450 # K
    wGB = 60 # nm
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
  petsc_options_value = 'asm      1              lu           gmres     31'

  l_max_its = 30
  l_tol = 1.0e-4
  nl_max_its = 20
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10

  start_time = 0.0
  end_time = 4000
  num_steps = 1000

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 10
    cutback_factor = 0.8
    growth_factor = 1.25
    optimal_iterations = 6
    iteration_window = 2
    linear_iteration_ratio = 100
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
  max_h_level = 2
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
[]