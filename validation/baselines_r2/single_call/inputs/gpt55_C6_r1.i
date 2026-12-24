[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 64
  ny = 64
  xmin = 0
  xmax = 500
  ymin = 0
  ymax = 500
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 16
  var_name_base = gr
[]

[Variables]
  [./PolycrystalVariables]
    family = LAGRANGE
    order = FIRST
  [../]
[]

[ICs]
  [./PolycrystalICs]
    [./PolycrystalVoronoi]
      grain_num = 100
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
    T = 500
    wGB = 20
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
  [../]
[]

[Kernels]
  [./PolycrystalKernel]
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

  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  nl_max_its = 20

  l_tol = 1e-4
  l_max_its = 100

  start_time = 0
  end_time = 500
  num_steps = 100

  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 1
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.25
    cutback_factor = 0.5
  [../]
[]

[Outputs]
  exodus = true
[]