[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 64
  ny = 64
  xmin = 0.0
  xmax = 1.0
  ymin = 0.0
  ymax = 1.0
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 20
  var_name_base = gr
[]

[Variables]
  [./gr0]
  [../]
  [./gr1]
  [../]
  [./gr2]
  [../]
  [./gr3]
  [../]
  [./gr4]
  [../]
  [./gr5]
  [../]
  [./gr6]
  [../]
  [./gr7]
  [../]
  [./gr8]
  [../]
  [./gr9]
  [../]
  [./gr10]
  [../]
  [./gr11]
  [../]
  [./gr12]
  [../]
  [./gr13]
  [../]
  [./gr14]
  [../]
  [./gr15]
  [../]
  [./gr16]
  [../]
  [./gr17]
  [../]
  [./gr18]
  [../]
  [./gr19]
  [../]
[]

[ICs]
  [./PolycrystalIC]
    type = PolycrystalVoronoi
    variable = gr0
    op_num = 20
    rand_seed = 12345
    columnar_3D = false
  [../]
[]

[Functions]
[]

[UserObjects]
  [./gb]
    type = GBEvolution
    T = 450
  [../]
[]

[Kernels]
  [./time0]
    type = TimeDerivative
    variable = gr0
  [../]
  [./time1]
    type = TimeDerivative
    variable = gr1
  [../]
  [./time2]
    type = TimeDerivative
    variable = gr2
  [../]
  [./time3]
    type = TimeDerivative
    variable = gr3
  [../]
  [./time4]
    type = TimeDerivative
    variable = gr4
  [../]
  [./time5]
    type = TimeDerivative
    variable = gr5
  [../]
  [./time6]
    type = TimeDerivative
    variable = gr6
  [../]
  [./time7]
    type = TimeDerivative
    variable = gr7
  [../]
  [./time8]
    type = TimeDerivative
    variable = gr8
  [../]
  [./time9]
    type = TimeDerivative
    variable = gr9
  [../]
  [./time10]
    type = TimeDerivative
    variable = gr10
  [../]
  [./time11]
    type = TimeDerivative
    variable = gr11
  [../]
  [./time12]
    type = TimeDerivative
    variable = gr12
  [../]
  [./time13]
    type = TimeDerivative
    variable = gr13
  [../]
  [./time14]
    type = TimeDerivative
    variable = gr14
  [../]
  [./time15]
    type = TimeDerivative
    variable = gr15
  [../]
  [./time16]
    type = TimeDerivative
    variable = gr16
  [../]
  [./time17]
    type = TimeDerivative
    variable = gr17
  [../]
  [./time18]
    type = TimeDerivative
    variable = gr18
  [../]
  [./time19]
    type = TimeDerivative
    variable = gr19
  [../]

  [./ac0]
    type = ACGrGrPoly
    variable = gr0
    v = 'gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac1]
    type = ACGrGrPoly
    variable = gr1
    v = 'gr0 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac2]
    type = ACGrGrPoly
    variable = gr2
    v = 'gr0 gr1 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac3]
    type = ACGrGrPoly
    variable = gr3
    v = 'gr0 gr1 gr2 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac4]
    type = ACGrGrPoly
    variable = gr4
    v = 'gr0 gr1 gr2 gr3 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac5]
    type = ACGrGrPoly
    variable = gr5
    v = 'gr0 gr1 gr2 gr3 gr4 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac6]
    type = ACGrGrPoly
    variable = gr6
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac7]
    type = ACGrGrPoly
    variable = gr7
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac8]
    type = ACGrGrPoly
    variable = gr8
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac9]
    type = ACGrGrPoly
    variable = gr9
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac10]
    type = ACGrGrPoly
    variable = gr10
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac11]
    type = ACGrGrPoly
    variable = gr11
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac12]
    type = ACGrGrPoly
    variable = gr12
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac13]
    type = ACGrGrPoly
    variable = gr13
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac14]
    type = ACGrGrPoly
    variable = gr14
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac15]
    type = ACGrGrPoly
    variable = gr15
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr16 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac16]
    type = ACGrGrPoly
    variable = gr16
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr17 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac17]
    type = ACGrGrPoly
    variable = gr17
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr18 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac18]
    type = ACGrGrPoly
    variable = gr18
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr19'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
  [./ac19]
    type = ACGrGrPoly
    variable = gr19
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18'
    mob_name = L
    gamma_name = gamma
    kappa_name = kappa
  [../]
[]

[Materials]
  [./constants]
    type = GenericConstantMaterial
    prop_names = 'L gamma kappa'
    prop_values = '1.0 1.0 1.0'
  [../]
[]

[BCs]
  [./periodic_x]
    type = Periodic
    variable = gr0
    primary = left
    secondary = right
  [../]
  [./periodic_y]
    type = Periodic
    variable = gr0
    primary = bottom
    secondary = top
  [../]
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  l_tol = 1e-6
  start_time = 0.0
  end_time = 10.0
  dt = 1e-3

  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 1e-3
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
    dt_min = 1e-6
    dt_max = 1e-1
  [../]
[]

[Preconditioning]
  [./SMP]
    type = SMP
    full = true
  [../]
[]

[Outputs]
  exodus = true
  csv = true
[]