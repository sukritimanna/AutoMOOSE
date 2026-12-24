
[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 200
  ny = 200
  xmin = 0
  xmax = 200
  ymin = 0
  ymax = 200
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 20
  var_name_base = gr
  grain_num = 100
  rand_seed = 42
[]

[Modules]
  [PhaseField]
    [./GBEvolution]
    [../]
  [../]
[]

[Variables]
  [./PolycrystalVariables]
  [../]
[]

[ICs]
  [./PolycrystalICs]
    [./PolycrystalVoronoi]
      grain_num = 100
      rand_seed = 42
    [../]
  [../]
[]

[AuxVariables]
  [./bnds]
    order = CONSTANT
    family = MONOMIAL
  [../]
[]

[AuxKernels]
  [./bnds_auxk]
    type = BndsCalcAux
    variable = bnds
    execute_on = 'initial timestep_end'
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
  [./GBEvolution]
    type = GBEvolution
    T = 450
    wGB = 5
    GBenergy = 0.708
    GBmob0 = 2.5e-6
    Q = 0.23
    molar_volume = 7.11e-6
    length_scale = 1.0e-9
    time_scale = 1.0e-9
  [../]
[]

[Postprocessors]
  [./num_grains]
    type = ElementAverageValue
    variable = bnds
    execute_on = 'initial timestep_end'
  [../]
  [./dt]
    type = TimestepSize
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
  scheme = 'implicit-euler'
  solve_type = NEWTON
  petsc_options_iname = '-pc_type -sub_pc_type -ksp_gmres_restart'
  petsc_options_value = 'asm lu 101'
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  start_time = 0.0
  end_time = 2000
  dtmin = 1e-6
  dtmax = 10
  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    cutback_factor = 0.8
    growth_factor = 1.2
    optimal_iterations = 8
    iteration_window = 2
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
