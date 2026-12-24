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
  xmax = 100
  ymin = 0
  ymax = 100
[]

[Variables]
  [PolycrystalVariables]
    family = LAGRANGE
    order = FIRST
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

[BCs]
  [Periodic]
    [all]
      auto_direction = 'x y'
    []
  []
[]

[Kernels]
  [PolycrystalKernel]
  []
[]

[Materials]
  [gb_evolution]
    type = GBEvolution
    T = 475
    wGB = 5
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
  solve_type = NEWTON
  scheme = bdf2

  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  nl_max_its = 25
  l_tol = 1e-4
  l_max_its = 100

  start_time = 0
  end_time = 1000

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.5
    cutback_factor = 0.5
    dtmin = 1e-6
    dtmax = 10
  []
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
[]