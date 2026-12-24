[GlobalParams]
  op_num = 50
  var_name_base = gr
[]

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

[Kernels]
  [./PolycrystalKernel]
  [../]
[]

[Materials]
  [./GBEvolution]
    type = GBEvolution
    T = 525
    wGB = 14
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    molar_volume = 7.11e-6
    length_scale = 1.0e-9
    time_scale = 1.0
  [../]
[]

[BCs]
  [./Periodic]
    [./all]
      auto_direction = 'x y'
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
  scheme = bdf2
  solve_type = PJFNK

  petsc_options_iname = '-pc_type -sub_pc_type'
  petsc_options_value = 'asm lu'

  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  nl_max_its = 20
  l_tol = 1e-4
  l_max_its = 50

  start_time = 0
  end_time = 1000

  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    dtmin = 1e-6
    dtmax = 10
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