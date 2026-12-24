[GlobalParams]
  op_num = 20
  var_name_base = gr
[]

[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 100
  ny = 100
  xmin = 0
  xmax = 500
  ymin = 0
  ymax = 500
  elem_type = QUAD4
[]

[BCs]
  [Periodic]
    [x]
      auto_direction = x
    []
    [y]
      auto_direction = y
    []
  []
[]

[Variables]
  [PolycrystalVariables]
    order = FIRST
    family = LAGRANGE
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalVoronoi]
      grain_num = 20
      rand_seed = 12345
    []
  []
[]

[Kernels]
  [PolycrystalKernel]
  []
[]

[Materials]
  [GBEvolution]
    type = GBEvolution
    T = 450
    wGB = 10
    GBenergy = 0.708
    GBmob0 = 2.5e-6
    Q = 0.23
  []
[]

[Preconditioning]
  [smp]
    type = SMP
    full = true
  []
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = PJFNK

  nl_abs_tol = 1e-9
  nl_rel_tol = 1e-8
  nl_max_its = 20
  l_tol = 1e-4
  l_max_its = 100

  start_time = 0
  end_time = 1000

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 1
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.25
    cutback_factor = 0.5
  []
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
[]