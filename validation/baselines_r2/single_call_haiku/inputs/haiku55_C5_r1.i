
[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 128
  ny = 128
  xmin = 0
  xmax = 1024
  ymin = 0
  ymax = 1024
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 50
  var_name_base = gr
  T = 550
[]

[Modules]
  [./PhaseField]
    [./PolycrystalVariables]
      op_num = 50
      var_name_base = gr
    [../]

    [./PolycrystalICs]
      [./PolycrystalVoronoi]
        op_num = 50
        var_name_base = gr
        grain_num = 50
        rand_seed = 12345
      [../]
    [../]

    [./PolycrystalKernel]
      op_num = 50
      var_name_base = gr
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
  [./GBEvolution]
    type = GBEvolution
    block = 0
    T = 550
    wGB = 6.0
    GBmob0 = 2.5e-6
    Q0 = 0.0
    GBenergy = 0.708
  [../]
[]

[Postprocessors]
  [./num_grains]
    type = FeatureCounter
    variable = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9'
  [../]
  [./total_area]
    type = VolumePostprocessor
    execute_on = 'initial timestep_end'
  [../]
[]

[Executioner]
  type = Transient
  scheme = 'implicit-euler'
  solve_type = 'NEWTON'
  petsc_options_iname = '-pc_type -ksp_gmres_restart'
  petsc_options_value = 'asm 101'
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  l_tol = 1e-4

  dt = 0.1
  dtmin = 1e-4
  dtmax = 10.0
  end_time = 1000.0

  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
    dtmin = 1e-4
    dtmax = 10.0
  [../]
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
  [./console]
    type = Console
    max_rows = 10
  [../]
[]
