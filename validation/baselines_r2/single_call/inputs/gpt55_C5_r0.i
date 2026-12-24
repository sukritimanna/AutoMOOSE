[GlobalParams]
  op_num = 50
  var_name_base = gr
[]

[Mesh]
  type = GeneratedMesh
  dim = 2
  elem_type = QUAD4
  nx = 64
  ny = 64
  xmin = 0.0
  xmax = 200.0
  ymin = 0.0
  ymax = 200.0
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
      grain_num = 50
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

[Kernels]
  [./PolycrystalKernel]
  [../]
[]

[Materials]
  [./grain_boundary_evolution]
    type = GBEvolution
    T = 550.0
    wGB = 8.0
    GBenergy = 0.708
    GBmob0 = 2.5e-6
    Q = 0.23
  [../]
[]

[Preconditioning]
  [./smp]
    type = SMP
    full = true
  [../]
[]

[Executioner]
  type = Transient
  solve_type = PJFNK
  scheme = implicit-euler

  nl_abs_tol = 1e-10
  nl_rel_tol = 1e-8
  nl_max_its = 25
  l_tol = 1e-4
  l_max_its = 100

  start_time = 0.0
  end_time = 100.0

  petsc_options_iname = '-pc_type -pc_hypre_type'
  petsc_options_value = 'hypre boomeramg'

  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    dtmin = 1e-6
    dtmax = 5.0
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.5
    cutback_factor = 0.5
  [../]
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
[]