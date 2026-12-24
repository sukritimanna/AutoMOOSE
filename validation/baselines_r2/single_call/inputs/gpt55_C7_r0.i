[GlobalParams]
  op_num = 16
  var_name_base = gr
[]

[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 80
  ny = 80
  xmin = 0
  xmax = 200
  ymin = 0
  ymax = 200
  elem_type = QUAD4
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
      grain_num = 100
      coloring_algorithm = bt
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
    T = 450
    wGB = 10
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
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
  solve_type = PJFNK
  scheme = bdf2

  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  nl_max_its = 25
  l_tol = 1e-4
  l_max_its = 100

  start_time = 0
  end_time = 100

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    dtmin = 1e-8
    dtmax = 2
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.25
    cutback_factor = 0.5
  []
[]

[Outputs]
  exodus = true
[]