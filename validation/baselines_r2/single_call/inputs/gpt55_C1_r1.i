[GlobalParams]
  op_num = 20
  var_name_base = gr
[]

[Mesh]
  type = GeneratedMesh
  dim = 2
  elem_type = QUAD4
  nx = 80
  ny = 80
  xmin = 0
  xmax = 200
  ymin = 0
  ymax = 200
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

[BCs]
  [Periodic]
    [all]
      auto_direction = 'x y'
    []
  []
[]

[Materials]
  [GBEvolution]
    type = GBEvolution
    T = 450
    wGB = 14
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
  []
[]

[Kernels]
  [PolycrystalKernel]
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
  solve_type = NEWTON
  scheme = bdf2

  nl_abs_tol = 1e-10
  nl_rel_tol = 1e-8
  nl_max_its = 20
  l_tol = 1e-4
  l_max_its = 50

  start_time = 0
  end_time = 1000

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.5
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.25
    cutback_factor = 0.5
  []
[]

[Outputs]
  exodus = true
  interval = 10
[]