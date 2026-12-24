
[Mesh]
  [generated]
    type = GeneratedMeshGenerator
    dim = 2
    nx = 128
    ny = 128
    xmax = 1000
    ymax = 1000
  []
[]

[GlobalParams]
  op_num = 25
  var_name_base = gr
[]

[Variables]
  [./PolycrystalVariables]
  [../]
[]

[ICs]
  [./PolycrystalICs]
    [./PolycrystalVoronoi]
      grain_num = 50
      rand_seed = 12345
      int_width = 8
    [../]
  [../]
[]

[BCs]
  [./Periodic]
    [./all]
      auto_direction = 'x y'
      variable = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24'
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
    T = 500
    wGB = 0.2
    GBmob0 = 2.5e-6
    Q0 = 0.0
    GBenergy = 0.708
  [../]
  [./GenericProperties]
    type = GenericConstantMaterial
    prop_names = 'L kappa_op'
    prop_values = '1.0 0.1'
  [../]
[]

[Executioner]
  type = Transient
  scheme = 'bdf2'
  solve_type = 'NEWTON'
  petsc_options_iname = '-pc_type'
  petsc_options_value = 'lu'
  l_max_its = 50
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  start_time = 0.0
  end_time = 5000
  dt = 0.5

  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.5
    dtmin = 1e-3
    dtmax = 10
    cutback_factor = 0.8
    growth_factor = 1.2
    optimal_iterations = 7
    iteration_window = 2
  [../]
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
[]
