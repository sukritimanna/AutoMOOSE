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
  op_num = 50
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
  [./gr20]
  [../]
  [./gr21]
  [../]
  [./gr22]
  [../]
  [./gr23]
  [../]
  [./gr24]
  [../]
  [./gr25]
  [../]
  [./gr26]
  [../]
  [./gr27]
  [../]
  [./gr28]
  [../]
  [./gr29]
  [../]
  [./gr30]
  [../]
  [./gr31]
  [../]
  [./gr32]
  [../]
  [./gr33]
  [../]
  [./gr34]
  [../]
  [./gr35]
  [../]
  [./gr36]
  [../]
  [./gr37]
  [../]
  [./gr38]
  [../]
  [./gr39]
  [../]
  [./gr40]
  [../]
  [./gr41]
  [../]
  [./gr42]
  [../]
  [./gr43]
  [../]
  [./gr44]
  [../]
  [./gr45]
  [../]
  [./gr46]
  [../]
  [./gr47]
  [../]
  [./gr48]
  [../]
  [./gr49]
  [../]
[]

[ICs]
  [./PolycrystalIC]
    type = PolycrystalVoronoi
    op_num = 50
    variable = gr0
    grain_num = 50
    rand_seed = 12345
    columnar_3D = false
  [../]
[]

[BCs]
  [./Periodic]
    [./all]
      auto_direction = 'x y'
    [../]
  [../]
[]

[UserObjects]
  [./voronoi]
    type = PolycrystalVoronoi
    op_num = 50
    grain_num = 50
    rand_seed = 12345
    columnar_3D = false
  [../]
  [./gb]
    type = GBEvolution
    T = 500
  [../]
[]

[Materials]
  [./pfmob]
    type = GenericConstantMaterial
    prop_names = 'L kappa gamma'
    prop_values = '1.0 1.0 1.0'
  [../]
[]

[Kernels]
  [./td_gr0]
    type = TimeDerivative
    variable = gr0
  [../]
  [./ie_gr0]
    type = ACGrGrPoly
    variable = gr0
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr1]
    type = TimeDerivative
    variable = gr1
  [../]
  [./ie_gr1]
    type = ACGrGrPoly
    variable = gr1
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr2]
    type = TimeDerivative
    variable = gr2
  [../]
  [./ie_gr2]
    type = ACGrGrPoly
    variable = gr2
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr3]
    type = TimeDerivative
    variable = gr3
  [../]
  [./ie_gr3]
    type = ACGrGrPoly
    variable = gr3
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr4]
    type = TimeDerivative
    variable = gr4
  [../]
  [./ie_gr4]
    type = ACGrGrPoly
    variable = gr4
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr5]
    type = TimeDerivative
    variable = gr5
  [../]
  [./ie_gr5]
    type = ACGrGrPoly
    variable = gr5
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr6]
    type = TimeDerivative
    variable = gr6
  [../]
  [./ie_gr6]
    type = ACGrGrPoly
    variable = gr6
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr7]
    type = TimeDerivative
    variable = gr7
  [../]
  [./ie_gr7]
    type = ACGrGrPoly
    variable = gr7
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr8]
    type = TimeDerivative
    variable = gr8
  [../]
  [./ie_gr8]
    type = ACGrGrPoly
    variable = gr8
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr9]
    type = TimeDerivative
    variable = gr9
  [../]
  [./ie_gr9]
    type = ACGrGrPoly
    variable = gr9
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr10]
    type = TimeDerivative
    variable = gr10
  [../]
  [./ie_gr10]
    type = ACGrGrPoly
    variable = gr10
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr11]
    type = TimeDerivative
    variable = gr11
  [../]
  [./ie_gr11]
    type = ACGrGrPoly
    variable = gr11
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr12]
    type = TimeDerivative
    variable = gr12
  [../]
  [./ie_gr12]
    type = ACGrGrPoly
    variable = gr12
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr13]
    type = TimeDerivative
    variable = gr13
  [../]
  [./ie_gr13]
    type = ACGrGrPoly
    variable = gr13
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr14]
    type = TimeDerivative
    variable = gr14
  [../]
  [./ie_gr14]
    type = ACGrGrPoly
    variable = gr14
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr15]
    type = TimeDerivative
    variable = gr15
  [../]
  [./ie_gr15]
    type = ACGrGrPoly
    variable = gr15
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr16]
    type = TimeDerivative
    variable = gr16
  [../]
  [./ie_gr16]
    type = ACGrGrPoly
    variable = gr16
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr17]
    type = TimeDerivative
    variable = gr17
  [../]
  [./ie_gr17]
    type = ACGrGrPoly
    variable = gr17
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr18]
    type = TimeDerivative
    variable = gr18
  [../]
  [./ie_gr18]
    type = ACGrGrPoly
    variable = gr18
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr19]
    type = TimeDerivative
    variable = gr19
  [../]
  [./ie_gr19]
    type = ACGrGrPoly
    variable = gr19
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr20]
    type = TimeDerivative
    variable = gr20
  [../]
  [./ie_gr20]
    type = ACGrGrPoly
    variable = gr20
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr21]
    type = TimeDerivative
    variable = gr21
  [../]
  [./ie_gr21]
    type = ACGrGrPoly
    variable = gr21
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr22]
    type = TimeDerivative
    variable = gr22
  [../]
  [./ie_gr22]
    type = ACGrGrPoly
    variable = gr22
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr23]
    type = TimeDerivative
    variable = gr23
  [../]
  [./ie_gr23]
    type = ACGrGrPoly
    variable = gr23
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr24]
    type = TimeDerivative
    variable = gr24
  [../]
  [./ie_gr24]
    type = ACGrGrPoly
    variable = gr24
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr25]
    type = TimeDerivative
    variable = gr25
  [../]
  [./ie_gr25]
    type = ACGrGrPoly
    variable = gr25
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr26]
    type = TimeDerivative
    variable = gr26
  [../]
  [./ie_gr26]
    type = ACGrGrPoly
    variable = gr26
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr27]
    type = TimeDerivative
    variable = gr27
  [../]
  [./ie_gr27]
    type = ACGrGrPoly
    variable = gr27
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr28]
    type = TimeDerivative
    variable = gr28
  [../]
  [./ie_gr28]
    type = ACGrGrPoly
    variable = gr28
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr29]
    type = TimeDerivative
    variable = gr29
  [../]
  [./ie_gr29]
    type = ACGrGrPoly
    variable = gr29
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr30]
    type = TimeDerivative
    variable = gr30
  [../]
  [./ie_gr30]
    type = ACGrGrPoly
    variable = gr30
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr31]
    type = TimeDerivative
    variable = gr31
  [../]
  [./ie_gr31]
    type = ACGrGrPoly
    variable = gr31
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr32]
    type = TimeDerivative
    variable = gr32
  [../]
  [./ie_gr32]
    type = ACGrGrPoly
    variable = gr32
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr33]
    type = TimeDerivative
    variable = gr33
  [../]
  [./ie_gr33]
    type = ACGrGrPoly
    variable = gr33
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr34]
    type = TimeDerivative
    variable = gr34
  [../]
  [./ie_gr34]
    type = ACGrGrPoly
    variable = gr34
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr35]
    type = TimeDerivative
    variable = gr35
  [../]
  [./ie_gr35]
    type = ACGrGrPoly
    variable = gr35
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr36]
    type = TimeDerivative
    variable = gr36
  [../]
  [./ie_gr36]
    type = ACGrGrPoly
    variable = gr36
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr37]
    type = TimeDerivative
    variable = gr37
  [../]
  [./ie_gr37]
    type = ACGrGrPoly
    variable = gr37
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr38]
    type = TimeDerivative
    variable = gr38
  [../]
  [./ie_gr38]
    type = ACGrGrPoly
    variable = gr38
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr39]
    type = TimeDerivative
    variable = gr39
  [../]
  [./ie_gr39]
    type = ACGrGrPoly
    variable = gr39
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr40]
    type = TimeDerivative
    variable = gr40
  [../]
  [./ie_gr40]
    type = ACGrGrPoly
    variable = gr40
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr41]
    type = TimeDerivative
    variable = gr41
  [../]
  [./ie_gr41]
    type = ACGrGrPoly
    variable = gr41
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr42]
    type = TimeDerivative
    variable = gr42
  [../]
  [./ie_gr42]
    type = ACGrGrPoly
    variable = gr42
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr43]
    type = TimeDerivative
    variable = gr43
  [../]
  [./ie_gr43]
    type = ACGrGrPoly
    variable = gr43
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr44]
    type = TimeDerivative
    variable = gr44
  [../]
  [./ie_gr44]
    type = ACGrGrPoly
    variable = gr44
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr45]
    type = TimeDerivative
    variable = gr45
  [../]
  [./ie_gr45]
    type = ACGrGrPoly
    variable = gr45
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr46]
    type = TimeDerivative
    variable = gr46
  [../]
  [./ie_gr46]
    type = ACGrGrPoly
    variable = gr46
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr47]
    type = TimeDerivative
    variable = gr47
  [../]
  [./ie_gr47]
    type = ACGrGrPoly
    variable = gr47
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr48]
    type = TimeDerivative
    variable = gr48
  [../]
  [./ie_gr48]
    type = ACGrGrPoly
    variable = gr48
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]

  [./td_gr49]
    type = TimeDerivative
    variable = gr49
  [../]
  [./ie_gr49]
    type = ACGrGrPoly
    variable = gr49
    mob_name = L
    kappa_name = kappa
    gamma_name = gamma
  [../]
[]

[Postprocessors]
  [./dt]
    type = TimestepSize
  [../]
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON
  petsc_options_iname = '-pc_type -ksp_gmres_restart'
  petsc_options_value = 'bjacobi 101'
  l_tol = 1e-6
  nl_tol = 1e-8
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  start_time = 0.0
  end_time = 10.0
  dt = 1e-4
  dtmin = 1e-8
  dtmax = 1e-1
  automatic_scaling = true

  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 1e-4
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
    linear_iteration_ratio = 100
  [../]
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
[]