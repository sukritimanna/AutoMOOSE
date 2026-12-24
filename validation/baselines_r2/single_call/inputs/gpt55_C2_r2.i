[GlobalParams]
  op_num = 20
  var_name_base = gr
[]

[Mesh]
  type = GeneratedMesh
  dim = 2
  xmin = 0
  xmax = 1000
  ymin = 0
  ymax = 1000
  nx = 80
  ny = 80
  elem_type = QUAD4
[]

[Variables]
  [./PolycrystalVariables]
    order = FIRST
    family = LAGRANGE
  [../]
[]

[ICs]
  [./PolycrystalICs]
    [./PolycrystalVoronoi]
      grain_num = 20
      rand_seed = 12345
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

[Materials]
  [./grain_boundary_evolution]
    type = GBEvolution
    T = 475
    wGB = 25
    GBenergy = 0.708
    GBmob0 = 2.5e-6
    Q = 0.23
  [../]
[]

[Kernels]
  [./PolycrystalKernel]
    [./TimeDerivative]
      type = TimeDerivative
    [../]
    [./ACInterface]
      type = ACInterface
      mob_name = L
      kappa_name = kappa
    [../]
    [./ACGrGrPoly]
      type = ACGrGrPoly
      mob_name = L
    [../]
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
  solve_type = PJFNK
  scheme = bdf2

  nl_abs_tol = 1e-10
  nl_rel_tol = 1e-8
  nl_max_its = 20

  l_tol = 1e-4
  l_max_its = 100

  start_time = 0
  end_time = 100

  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    dt_min = 1e-8
    dt_max = 2.0
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.25
    cutback_factor = 0.5
  [../]
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
[]