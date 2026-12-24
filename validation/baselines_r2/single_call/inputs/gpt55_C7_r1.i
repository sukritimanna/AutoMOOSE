[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 50
  ny = 50
  xmin = 0
  xmax = 100
  ymin = 0
  ymax = 100
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 100
  var_name_base = gr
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
      grain_num = 100
      rand_seed = 12345
    [../]
  [../]
[]

[BCs]
  [./Periodic]
    [./x_periodic]
      auto_direction = x
    [../]
    [./y_periodic]
      auto_direction = y
    [../]
  [../]
[]

[Kernels]
  [./PolycrystalKernel]
  [../]
[]

[Materials]
  [./gb_evolution]
    type = GBEvolution
    T = 450
    wGB = 6
    GBenergy = 0.708
    GBmob0 = 2.5e-6
    Q = 0.23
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

  petsc_options_iname = '-pc_type -sub_pc_type -pc_asm_overlap -ksp_gmres_restart'
  petsc_options_value = 'asm ilu 2 100'

  nl_abs_tol = 1e-10
  nl_rel_tol = 1e-8
  nl_max_its = 15
  l_max_its = 100

  start_time = 0
  end_time = 1000

  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    dt_min = 1e-6
    dt_max = 10
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.5
    cutback_factor = 0.5
  [../]
[]

[Outputs]
  exodus = true
  print_linear_residuals = false
[]