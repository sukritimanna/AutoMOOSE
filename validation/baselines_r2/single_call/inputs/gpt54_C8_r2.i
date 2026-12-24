[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 128
  ny = 128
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
    polycrystal_ic_uo = voronoi
  [../]
[]

[UserObjects]
  [./voronoi]
    type = PolycrystalVoronoi
    op_num = 100
    grain_num = 100
    rand_seed = 12345
    columnar_3D = false
  [../]
[]

[Functions]
  [./T]
    type = ParsedFunction
    expression = 525.0
  [../]
[]

[Materials]
  [./gb]
    type = GBEvolution
    T = T
    wGB = 1.0
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    molar_volume = 7.11e-6
  [../]
[]

[Kernels]
  [./PolycrystalKernel]
    type = ACGrGrPoly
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
  solve_type = PJFNK
  start_time = 0.0
  end_time = 200.0
  dt = 0.01
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-11
  l_tol = 1e-4
  l_max_its = 50
  petsc_options_iname = '-pc_type -sub_pc_type -ksp_gmres_restart'
  petsc_options_value = 'asm ilu 101'

  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.01
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
    dt_min = 1e-6
    dt_max = 1.0
  [../]
[]

[Outputs]
  exodus = true
  csv = true
[]