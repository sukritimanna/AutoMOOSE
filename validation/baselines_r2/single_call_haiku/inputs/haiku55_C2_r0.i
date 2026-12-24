
[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 100
  ny = 100
  xmin = 0
  xmax = 1000
  ymin = 0
  ymax = 1000
  elem_type = QUAD4
[]

[BCs]
  [./Periodic]
    [./all]
      auto_direction = 'x y'
    [../]
  [../]
[]

[Modules]
  [./PhaseField]
    [./PolycrystalVariables]
      op_num = 20
      var_name_base = gr
    [../]
    [./PolycrystalICs]
      [./PolycrystalVoronoi]
        grain_num = 20
        rand_seed = 12345
        int_width = 6
      [../]
    [../]
    [./PolycrystalKernel]
      op_num = 20
      var_name_base = gr
      wGB = 6
    [../]
  [../]
[]

[Materials]
  [./GBEvolution]
    type = GBEvolution
    T = 475
    wGB = 6
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    block = 0
  [../]
[]

[Postprocessors]
  [./num_grains]
    type = ElementAverageValue
    variable = gr0
  [../]
  [./total_area]
    type = VolumePostprocessor
    execute_on = 'initial timestep_end'
  [../]
[]

[Executioner]
  type = Transient
  scheme = 'implicit-euler'
  solve_type = PJFNK
  petsc_options_iname = '-pc_type -sub_pc_type -ksp_gmres_restart'
  petsc_options_value = 'asm lu 100'
  automatic_scaling = true
  num_steps = 100000
  end_time = 5000

  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    cutback_factor = 0.8
    growth_factor = 1.2
    optimal_iterations = 8
    iteration_window = 2
    linear_iteration_ratio = 100
    dtmin = 1e-4
    dtmax = 50
  [../]

  nl_abs_tol = 1e-9
  nl_rel_tol = 1e-7
  nl_max_its = 15
  l_tol = 1e-4
  l_max_its = 100
[]

[Outputs]
  print_linear_residuals = false
  [./exodus]
    type = Exodus
    execute_on = 'initial timestep_end'
    interval = 10
  [../]
  [./console]
    type = Console
    max_rows = 15
  [../]
[]
