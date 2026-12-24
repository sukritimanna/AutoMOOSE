[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 100
  ny = 100
  xmin = 0
  xmax = 1000
  ymin = 0
  ymax = 1000
[]

[GlobalParams]
  op_num = 12
  var_name_base = gr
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
      grain_num = 100
      rand_seed = 12345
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
    T = 500
    wGB = 14
    GBenergy = 0.708
    GBmob0 = 2.5e-6
    Q = 0.23
    length_scale = 1.0e-9
    time_scale = 1.0
  []
[]

[BCs]
  [Periodic]
    [x]
      primary = right
      secondary = left
      translation = '1000 0 0'
    []
    [y]
      primary = top
      secondary = bottom
      translation = '0 1000 0'
    []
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

  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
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
    dtmin = 1e-6
    dtmax = 20
  []
[]

[Outputs]
  exodus = true
  print_linear_residuals = false
[]