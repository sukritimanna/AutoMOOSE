
# 2D polycrystalline grain growth: GBEvolution + PolycrystalVoronoi IC
# 100 initial grains, T = 525 K, periodic square domain, adaptive time stepping

[GlobalParams]
  op_num = 100
  var_name_base = gr
  int_width = 0.5
[]

[Mesh]
  [generated]
    type = GeneratedMeshGenerator
    dim = 2
    nx = 200
    ny = 200
    xmin = 0
    xmax = 200
    ymin = 0
    ymax = 200
  []
[]

[BCs]
  [Periodic]
    [all]
      auto_direction = 'x y'
    []
  []
[]

[Variables]
  [PolycrystalVariables]
    type = PolycrystalVariablesAction
    op_num = 100
    var_name_base = gr
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalVoronoiIC]
      grain_num = 100
      rand_seed = 12345
      structure_type = grain
    []
  []
[]

[Kernels]
  [PolycrystalKernel]
    type = PolycrystalKernelAction
    op_num = 100
    var_name_base = gr
  []
[]

[Materials]
  [GBEvolution]
    type = GBEvolution
    T = 525                  # K
    wGB = 0.5                # GB width parameter (nm)
    GBmob0 = 2.5e-6          # GB mobility prefactor (m^4/(J*s))
    Q = 0.23                 # activation energy (eV)
    GBenergy = 0.708         # GB energy (J/m^2)
    block = 0
  []
[]

[Postprocessors]
  [num_grains]
    type = ElementIntegralGrainTracker? 
  []
[]

[UserObjects]
  [grain_tracker]
    type = GrainTracker
    execute_on = 'initial timestep_end'
    connecting_threshold = 0.2
  []
[]

[AuxVariables]
  [bnds]
  []
[]

[AuxKernels]
  [bnds_aux]
    type = BndsCalcAux
    variable = bnds
    execute_on = 'initial timestep_end'
  []
[]

[Executioner]
  type = Transient
  scheme = 'implicit-euler'
  solve_type = NEWTON
  petsc_options_iname = '-pc_type -pc_hypre_type'
  petsc_options_value = 'hypre boomeramg'
  l_max_its = 30
  l_tol = 1.0e-4
  nl_max_its = 20
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10

  start_time = 0.0
  end_time = 500.0

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    dt_min = 1.0e-4
    dt_max = 5.0
    cutback_factor = 0.8
    growth_factor = 1.2
    optimal_iterations = 8
    iteration_window = 2
  []
[]

[Outputs]
  print_linear_residuals = false
  [exodus]
    type = Exodus
    execute_on = 'initial timestep_end'
    interval = 10
  []
  [console]
    type = Console
    max_rows = 10
  []
[]
