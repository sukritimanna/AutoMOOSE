[Mesh]
  type = GeneratedMesh
  dim = 2
  elem_type = QUAD4
  xmin = 0
  xmax = 200
  ymin = 0
  ymax = 200
  nx = 40
  ny = 40
[]

[GlobalParams]
  op_num = 20
  var_name_base = eta
[]

[Variables]
  [./PolycrystalVariables]
    order = FIRST
    family = LAGRANGE
  [../]
[]

[AuxVariables]
  [./bnds]
    order = FIRST
    family = LAGRANGE
  [../]
[]

[ICs]
  [./PolycrystalICs]
    [./PolycrystalVoronoi]
      grain_num = 20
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

[AuxKernels]
  [./bnds_aux]
    type = BndsCalcAux
    variable = bnds
    execute_on = 'initial timestep_end'
  [../]
[]

[Materials]
  [./grain_boundary]
    type = GBEvolution
    T = 450
    wGB = 10
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    length_scale = 1.0e-9
    time_scale = 1.0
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
  scheme = bdf2
  solve_type = PJFNK

  nl_abs_tol = 1e-10
  nl_rel_tol = 1e-8
  nl_max_its = 20
  l_tol = 1e-4
  l_max_its = 100

  start_time = 0
  end_time = 1000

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
  execute_on = 'initial timestep_end'
[]