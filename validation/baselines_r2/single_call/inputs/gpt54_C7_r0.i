[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 64
  ny = 64
  xmin = 0.0
  xmax = 1.0
  ymin = 0.0
  ymax = 1.0
[]

[GlobalParams]
  op_num = 100
  var_name_base = gr
[]

[Variables]
  [./PolycrystalVariables]
  [../]
[]

[ICs]
  [./PolycrystalICs]
    polycrystal_ic_uo = poly_ic
  [../]
[]

[UserObjects]
  [./poly_ic]
    type = PolycrystalVoronoi
    op_num = 100
    rand_seed = 12345
    grain_num = 100
    columnar_3D = false
  [../]
  [./gbematerial]
    type = GBEvolution
    T = 450
    wGB = 1.0
    length_scale = 1.0
    time_scale = 1.0
    molar_volume = 1.0
    GBmob0 = 1.0
    Q = 0.0
  [../]
[]

[Kernels]
  [./PolycrystalKernel]
    grain_growth_user_object = gbematerial
    implicit = true
  [../]
[]

[BCs]
  [./Periodic]
    [./all]
      auto_direction = 'x y'
    [../]
  [../]
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON
  l_tol = 1e-6
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  dt = 1e-4
  dtmin = 1e-8
  end_time = 1.0
  num_steps = 100000

  [./TimeStepper]
    type = IterationAdaptiveDT
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
    dt = 1e-4
  [../]
[]

[Preconditioning]
  [./SMP]
    type = SMP
    full = true
  [../]
[]

[Outputs]
  exodus = true
  csv = true
  perf_graph = true
[]