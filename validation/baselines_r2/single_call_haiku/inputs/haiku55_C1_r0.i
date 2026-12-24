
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

[GlobalParams]
  op_num = 20
  var_name_base = gr
  int_width = 10
[]

[Variables]
  [./PolycrystalVariables]
    op_num = 20
    var_name_base = gr
  [../]
[]

[ICs]
  [./PolycrystalICs]
    [./PolycrystalVoronoi]
      op_num = 20
      var_name_base = gr
      grain_num = 20
      rand_seed = 4242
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
    op_num = 20
    var_name_base = gr
  [../]
[]

[Materials]
  [./GBEvolution]
    T = 450
    wGB = 0.5
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
  [../]
[]

[Postprocessors]
  [./num_grains_proxy]
    type = ElementIntegralVariablePostprocessor
    variable = gr0
  [../]
  [./dt]
    type = TimestepSize
  [../]
[]

[Preconditioning]
  [./SMP]
    type = SMP
    full = true
  [../]
[]

[Executioner]
  type = Transient
  scheme = 'implicit-euler'
  solve_type = 'NEWTON'
  petsc_options_iname = '-pc_type -pc_hypre_type'
  petsc_options_value = 'hypre boomeramg'
  l_max_its = 30
  l_tol = 1.0e-4
  nl_max_its = 20
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10
  start_time = 0.0
  end_time = 5000
  dt = 1.0
  dtmin = 1.0e-3
  dtmax = 50
  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 1.0
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
  [../]
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
  [./console]
    type = Console
    max_rows = 10
  [../]
[]
