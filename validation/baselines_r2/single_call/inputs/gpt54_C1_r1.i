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
[/Mesh]

[GlobalParams]
  op_num = 20
  var_name_base = gr
[/GlobalParams]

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
[/Variables]

[ICs]
  [./PolycrystalIC]
    type = PolycrystalVoronoi
    variable = gr0
    op_num = 20
    rand_seed = 12345
    columnar_3D = false
  [../]
[/ICs]

[BCs]
  [./Periodic]
    type = Periodic
    variable = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    auto_direction = 'x y'
  [../]
[/BCs]

[Materials]
  [./gb]
    type = GBEvolution
    T = 450
    wGB = 1.0
    length_scale = 1.0
    time_scale = 1.0
  [../]
[/Materials]

[Kernels]
  [./time_gr0]
    type = TimeDerivative
    variable = gr0
  [../]
  [./ac_gr0]
    type = ACGrGrPoly
    variable = gr0
  [../]

  [./time_gr1]
    type = TimeDerivative
    variable = gr1
  [../]
  [./ac_gr1]
    type = ACGrGrPoly
    variable = gr1
  [../]

  [./time_gr2]
    type = TimeDerivative
    variable = gr2
  [../]
  [./ac_gr2]
    type = ACGrGrPoly
    variable = gr2
  [../]

  [./time_gr3]
    type = TimeDerivative
    variable = gr3
  [../]
  [./ac_gr3]
    type = ACGrGrPoly
    variable = gr3
  [../]

  [./time_gr4]
    type = TimeDerivative
    variable = gr4
  [../]
  [./ac_gr4]
    type = ACGrGrPoly
    variable = gr4
  [../]

  [./time_gr5]
    type = TimeDerivative
    variable = gr5
  [../]
  [./ac_gr5]
    type = ACGrGrPoly
    variable = gr5
  [../]

  [./time_gr6]
    type = TimeDerivative
    variable = gr6
  [../]
  [./ac_gr6]
    type = ACGrGrPoly
    variable = gr6
  [../]

  [./time_gr7]
    type = TimeDerivative
    variable = gr7
  [../]
  [./ac_gr7]
    type = ACGrGrPoly
    variable = gr7
  [../]

  [./time_gr8]
    type = TimeDerivative
    variable = gr8
  [../]
  [./ac_gr8]
    type = ACGrGrPoly
    variable = gr8
  [../]

  [./time_gr9]
    type = TimeDerivative
    variable = gr9
  [../]
  [./ac_gr9]
    type = ACGrGrPoly
    variable = gr9
  [../]

  [./time_gr10]
    type = TimeDerivative
    variable = gr10
  [../]
  [./ac_gr10]
    type = ACGrGrPoly
    variable = gr10
  [../]

  [./time_gr11]
    type = TimeDerivative
    variable = gr11
  [../]
  [./ac_gr11]
    type = ACGrGrPoly
    variable = gr11
  [../]

  [./time_gr12]
    type = TimeDerivative
    variable = gr12
  [../]
  [./ac_gr12]
    type = ACGrGrPoly
    variable = gr12
  [../]

  [./time_gr13]
    type = TimeDerivative
    variable = gr13
  [../]
  [./ac_gr13]
    type = ACGrGrPoly
    variable = gr13
  [../]

  [./time_gr14]
    type = TimeDerivative
    variable = gr14
  [../]
  [./ac_gr14]
    type = ACGrGrPoly
    variable = gr14
  [../]

  [./time_gr15]
    type = TimeDerivative
    variable = gr15
  [../]
  [./ac_gr15]
    type = ACGrGrPoly
    variable = gr15
  [../]

  [./time_gr16]
    type = TimeDerivative
    variable = gr16
  [../]
  [./ac_gr16]
    type = ACGrGrPoly
    variable = gr16
  [../]

  [./time_gr17]
    type = TimeDerivative
    variable = gr17
  [../]
  [./ac_gr17]
    type = ACGrGrPoly
    variable = gr17
  [../]

  [./time_gr18]
    type = TimeDerivative
    variable = gr18
  [../]
  [./ac_gr18]
    type = ACGrGrPoly
    variable = gr18
  [../]

  [./time_gr19]
    type = TimeDerivative
    variable = gr19
  [../]
  [./ac_gr19]
    type = ACGrGrPoly
    variable = gr19
  [../]
[/Kernels]

[Executioner]
  type = Transient
  solve_type = PJFNK
  scheme = bdf2
  dt = 1e-3
  end_time = 1.0
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-11
  l_tol = 1e-4
  l_max_its = 50
  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 1e-3
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
    dt_min = 1e-6
    dt_max = 1e-2
  [../]
[/Executioner]

[Preconditioning]
  [./SMP]
    type = SMP
    full = true
  [../]
[/Preconditioning]

[Outputs]
  exodus = true
  csv = true
[/Outputs]