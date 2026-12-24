
[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 128
  ny = 128
  xmin = 0
  xmax = 1024
  ymin = 0
  ymax = 1024
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 100
  var_name_base = gr
  polycrystal_ic_uo = voronoi
  T = 500
[]

[UserObjects]
  [./voronoi]
    type = PolycrystalVoronoi
    grain_num = 100
    rand_seed = 12345
    coloring_algorithm = jp
  [../]
[]

[Variables]
  [./PolycrystalVariables]
  [../]
[]

[ICs]
  [./PolycrystalICs]
    [./PolycrystalVoronoiVoidIC]
    [../]
  [../]
[]

[BCs]
  [./Periodic]
    [./all]
      auto_direction = 'x y'
    [../]
  [../]
[]

[Kernels]
  [./PolycrystalKernel]
  [../]
[]

[Materials]
  [./GBEvolution]
    type = GBEvolution
    T = 500
    wGB = 6.0
    GBmob0 = 2.5e-06
    Q = 0.23
    GBenergy = 0.708
    block = 0
  [../]
[]

[Postprocessors]
  [./num_grains]
    type = FeatureCounter
    variable = gr0
    execute_on = 'initial timestep_end'
  [../]
  [./total_area]
    type = ElementIntegralVariablePostprocessor
    variable = gr0
    execute_on = 'initial timestep_end'
  [../]
  [./dt]
    type = TimestepSize
    execute_on = 'initial timestep_end'
  [../]
[]

[UserObjects]
  [./voronoi]
    type = PolycrystalVoronoi
    grain_num = 100
    rand_seed = 12345
    coloring_algorithm = jp
  [../]
[]

[Executioner]
  type = Transient
  scheme = 'implicit-euler'
  solve_type = NEWTON
  petsc_options_iname = '-pc_type -ksp_gmres_restart -pc_hypre_type'
  petsc_options_value = 'hypre boomeramg 31'
  l_max_its = 30
  nl_max_its = 20
  l_tol = 1.0e-4
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10

  start_time = 0.0
  end_time = 5000
  num_steps = 100000
  dtmin = 1.0e-4
  dtmax = 20.0

  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.5
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.7
    cutback_factor_at_failure = 0.5
  [../]
[]

[Outputs]
  print_linear_residuals = false
  perf_graph = true
  [./exodus]
    type = Exodus
    execute_on = 'initial timestep_end'
    interval = 10
  [../]
  [./console]
    type = Console
    max_rows = 10
  [../]
[]
