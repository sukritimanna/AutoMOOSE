
[GlobalParams]
  op_num = 5
  var_name_base = gr
  T = 525
[]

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

[Problem]
  type = FEProblem
  coord_type = XYZ
[]

[Variables]
  [./gr0]
    order = FIRST
    family = LAGRANGE
    [./InitialCondition]
      type = PolycrystalVoronoi
      grain_num = 100
      rand_seed = 12345
      op_index = 0
    [../]
  [../]
  [./gr1]
    order = FIRST
    family = LAGRANGE
    [./InitialCondition]
      type = PolycrystalVoronoi
      grain_num = 100
      rand_seed = 12345
      op_index = 1
    [../]
  [../]
  [./gr2]
    order = FIRST
    family = LAGRANGE
    [./InitialCondition]
      type = PolycrystalVoronoi
      grain_num = 100
      rand_seed = 12345
      op_index = 2
    [../]
  [../]
  [./gr3]
    order = FIRST
    family = LAGRANGE
    [./InitialCondition]
      type = PolycrystalVoronoi
      grain_num = 100
      rand_seed = 12345
      op_index = 3
    [../]
  [../]
  [./gr4]
    order = FIRST
    family = LAGRANGE
    [./InitialCondition]
      type = PolycrystalVoronoi
      grain_num = 100
      rand_seed = 12345
      op_index = 4
    [../]
  [../]
[]

[BCs]
  [./Periodic]
    [./all]
      variable = 'gr0 gr1 gr2 gr3 gr4'
      auto_direction = 'x y'
    [../]
  [../]
[]

[Kernels]
  [./TimeDerivative_gr0]
    type = TimeDerivative
    variable = gr0
  [../]
  [./ACBulk_gr0]
    type = ACGBPoly
    variable = gr0
    v = 'gr1 gr2 gr3 gr4'
    mob_name = GBmob0
  [../]
  [./ACInterface_gr0]
    type = ACInterface
    variable = gr0
    kappa_name = kappa_op
    mob_name = GBmob0
  [../]

  [./TimeDerivative_gr1]
    type = TimeDerivative
    variable = gr1
  [../]
  [./ACBulk_gr1]
    type = ACGBPoly
    variable = gr1
    v = 'gr0 gr2 gr3 gr4'
    mob_name = GBmob0
  [../]
  [./ACInterface_gr1]
    type = ACInterface
    variable = gr1
    kappa_name = kappa_op
    mob_name = GBmob0
  [../]

  [./TimeDerivative_gr2]
    type = TimeDerivative
    variable = gr2
  [../]
  [./ACBulk_gr2]
    type = ACGBPoly
    variable = gr2
    v = 'gr0 gr1 gr3 gr4'
    mob_name = GBmob0
  [../]
  [./ACInterface_gr2]
    type = ACInterface
    variable = gr2
    kappa_name = kappa_op
    mob_name = GBmob0
  [../]

  [./TimeDerivative_gr3]
    type = TimeDerivative
    variable = gr3
  [../]
  [./ACBulk_gr3]
    type = ACGBPoly
    variable = gr3
    v = 'gr0 gr1 gr2 gr4'
    mob_name = GBmob0
  [../]
  [./ACInterface_gr3]
    type = ACInterface
    variable = gr3
    kappa_name = kappa_op
    mob_name = GBmob0
  [../]

  [./TimeDerivative_gr4]
    type = TimeDerivative
    variable = gr4
  [../]
  [./ACBulk_gr4]
    type = ACGBPoly
    variable = gr4
    v = 'gr0 gr1 gr2 gr3'
    mob_name = GBmob0
  [../]
  [./ACInterface_gr4]
    type = ACInterface
    variable = gr4
    kappa_name = kappa_op
    mob_name = GBmob0
  [../]
[]

[AuxVariables]
  [./bnds]
    order = FIRST
    family = LAGRANGE
  [../]
[]

[AuxKernels]
  [./bnds_auxk]
    type = BndsCalcAux
    variable = bnds
    v = 'gr0 gr1 gr2 gr3 gr4'
    execute_on = 'initial timestep_end'
  [../]
[]

[Materials]
  [./GBEvolution]
    type = GBEvolution
    block = 0
    T = 525
    wGB = 0.1
    GBmob0 = 2.5e-6
    Q0 = 0.0
    GBenergy = 0.708
    molar_volume = 7.1e-6
    grain_boundary_mobility = GBmob0
    grain_boundary_energy = GBenergy
    GBMobility = GBmob
    GBenergy_out = sigma
  [../]
[]

[Postprocessors]
  [./num_grains]
    type = ElementAverageValue
    variable = bnds
    execute_on = 'initial timestep_end'
  [../]
  [./total_free_energy]
    type = ElementIntegralVariablePostprocessor
    variable = bnds
    execute_on = 'initial timestep_end'
  [../]
  [./dt_pp]
    type = TimestepSize
    execute_on = 'initial timestep_end'
  [../]
[]

[UserObjects]
  [./terminator]
    type = Terminator
    expression = 'num_grains < 0.0001'
  [../]
[]

[Executioner]
  type = Transient
  scheme = 'implicit-euler'
  solve_type = 'PJFNK'
  petsc_options_iname = '-pc_type -sub_pc_type -ksp_gmres_restart'
  petsc_options_value = 'asm lu 101'
  automatic_scaling = true
  l_max_its = 30
  l_tol = 1.0e-4
  nl_max_its = 20
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10
  start_time = 0.0
  end_time = 5000
  dtmin = 1.0e-4
  dtmax = 50
  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 1.0
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.7
    linear_iteration_ratio = 100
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
