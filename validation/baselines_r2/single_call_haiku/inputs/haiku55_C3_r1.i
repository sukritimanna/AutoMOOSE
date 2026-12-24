
[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 256
  ny = 256
  xmin = 0
  xmax = 512
  ymin = 0
  ymax = 512
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 10
  var_name_base = gr
  T = 500
[]

[UserObjects]
  [voronoi]
    type = PolycrystalVoronoi
    grain_num = 50
    coloring_algorithm = jp
    rand_seed = 12345
    polycrystal_ic_uo = voronoi
  []
[]

[PolycrystalVariables]
  op_num = 10
  var_name_base = gr
[]

[PolycrystalICs]
  [PolycrystalVoronoiVoidIC]
    polycrystal_ic_uo = voronoi
  []
[]

[PolycrystalKernels]
  op_num = 10
  var_name_base = gr
[]

[BCs]
  [Periodic]
    [all]
      auto_direction = 'x y'
      variable = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9'
    []
  []
[]

[Materials]
  [GBEvolution]
    type = GBEvolution
    T = 500
    wGB = 6
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    var_name_base = gr
    op_num = 10
  []
[]

[Postprocessors]
  [dt]
    type = TimestepSize
  []
  [num_nodes]
    type = NumNodes
  []
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON
  petsc_options_iname = '-pc_type -sub_pc_type -ksp_gmres_restart'
  petsc_options_value = 'asm lu 101'
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  start_time = 0
  end_time = 5000
  dt = 1
  dtmin = 1e-4
  dtmax = 50
  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 1
    optimal_iterations = 7
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.8
    cutback_factor_at_failure = 0.5
  []
[]

[Outputs]
  print_linear_residuals = false
  [out]
    type = Exodus
    time_step_interval = 10
  []
  [csv]
    type = CSV
    execute_on = 'initial timestep_end'
  []
[]
