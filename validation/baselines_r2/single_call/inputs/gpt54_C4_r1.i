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
  op_num = 50
  var_name_base = gr
[]

[Variables]
  [./gr0]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr1]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr2]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr3]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr4]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr5]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr6]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr7]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr8]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr9]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr10]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr11]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr12]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr13]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr14]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr15]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr16]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr17]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr18]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr19]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr20]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr21]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr22]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr23]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr24]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr25]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr26]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr27]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr28]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr29]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr30]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr31]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr32]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr33]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr34]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr35]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr36]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr37]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr38]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr39]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr40]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr41]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr42]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr43]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr44]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr45]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr46]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr47]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr48]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr49]
    order = FIRST
    family = LAGRANGE
  [../]
[]

[ICs]
  [./PolycrystalIC]
    type = PolycrystalVoronoi
    variable = gr0
    op_num = 50
    rand_seed = 12345
    columnar_3D = false
    grain_patch_size = 0.1
  [../]
[]

[UserObjects]
  [./grain_growth]
    type = GBEvolution
    T = 525
  [../]
[]

[Materials]
  [./pfmob]
    type = GBEvolution
    T = 525
    op_num = 50
    var_name_base = gr
  [../]
[]

[Kernels]
  [./time0]
    type = TimeDerivative
    variable = gr0
  [../]
  [./ie0]
    type = ACInterface
    variable = gr0
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk0]
    type = ACGrGrPoly
    variable = gr0
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time1]
    type = TimeDerivative
    variable = gr1
  [../]
  [./ie1]
    type = ACInterface
    variable = gr1
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk1]
    type = ACGrGrPoly
    variable = gr1
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time2]
    type = TimeDerivative
    variable = gr2
  [../]
  [./ie2]
    type = ACInterface
    variable = gr2
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk2]
    type = ACGrGrPoly
    variable = gr2
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time3]
    type = TimeDerivative
    variable = gr3
  [../]
  [./ie3]
    type = ACInterface
    variable = gr3
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk3]
    type = ACGrGrPoly
    variable = gr3
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time4]
    type = TimeDerivative
    variable = gr4
  [../]
  [./ie4]
    type = ACInterface
    variable = gr4
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk4]
    type = ACGrGrPoly
    variable = gr4
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time5]
    type = TimeDerivative
    variable = gr5
  [../]
  [./ie5]
    type = ACInterface
    variable = gr5
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk5]
    type = ACGrGrPoly
    variable = gr5
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time6]
    type = TimeDerivative
    variable = gr6
  [../]
  [./ie6]
    type = ACInterface
    variable = gr6
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk6]
    type = ACGrGrPoly
    variable = gr6
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time7]
    type = TimeDerivative
    variable = gr7
  [../]
  [./ie7]
    type = ACInterface
    variable = gr7
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk7]
    type = ACGrGrPoly
    variable = gr7
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time8]
    type = TimeDerivative
    variable = gr8
  [../]
  [./ie8]
    type = ACInterface
    variable = gr8
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk8]
    type = ACGrGrPoly
    variable = gr8
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time9]
    type = TimeDerivative
    variable = gr9
  [../]
  [./ie9]
    type = ACInterface
    variable = gr9
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk9]
    type = ACGrGrPoly
    variable = gr9
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time10]
    type = TimeDerivative
    variable = gr10
  [../]
  [./ie10]
    type = ACInterface
    variable = gr10
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk10]
    type = ACGrGrPoly
    variable = gr10
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time11]
    type = TimeDerivative
    variable = gr11
  [../]
  [./ie11]
    type = ACInterface
    variable = gr11
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk11]
    type = ACGrGrPoly
    variable = gr11
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time12]
    type = TimeDerivative
    variable = gr12
  [../]
  [./ie12]
    type = ACInterface
    variable = gr12
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk12]
    type = ACGrGrPoly
    variable = gr12
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time13]
    type = TimeDerivative
    variable = gr13
  [../]
  [./ie13]
    type = ACInterface
    variable = gr13
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk13]
    type = ACGrGrPoly
    variable = gr13
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time14]
    type = TimeDerivative
    variable = gr14
  [../]
  [./ie14]
    type = ACInterface
    variable = gr14
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk14]
    type = ACGrGrPoly
    variable = gr14
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time15]
    type = TimeDerivative
    variable = gr15
  [../]
  [./ie15]
    type = ACInterface
    variable = gr15
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk15]
    type = ACGrGrPoly
    variable = gr15
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time16]
    type = TimeDerivative
    variable = gr16
  [../]
  [./ie16]
    type = ACInterface
    variable = gr16
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk16]
    type = ACGrGrPoly
    variable = gr16
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time17]
    type = TimeDerivative
    variable = gr17
  [../]
  [./ie17]
    type = ACInterface
    variable = gr17
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk17]
    type = ACGrGrPoly
    variable = gr17
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time18]
    type = TimeDerivative
    variable = gr18
  [../]
  [./ie18]
    type = ACInterface
    variable = gr18
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk18]
    type = ACGrGrPoly
    variable = gr18
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time19]
    type = TimeDerivative
    variable = gr19
  [../]
  [./ie19]
    type = ACInterface
    variable = gr19
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk19]
    type = ACGrGrPoly
    variable = gr19
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time20]
    type = TimeDerivative
    variable = gr20
  [../]
  [./ie20]
    type = ACInterface
    variable = gr20
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk20]
    type = ACGrGrPoly
    variable = gr20
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time21]
    type = TimeDerivative
    variable = gr21
  [../]
  [./ie21]
    type = ACInterface
    variable = gr21
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk21]
    type = ACGrGrPoly
    variable = gr21
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time22]
    type = TimeDerivative
    variable = gr22
  [../]
  [./ie22]
    type = ACInterface
    variable = gr22
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk22]
    type = ACGrGrPoly
    variable = gr22
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time23]
    type = TimeDerivative
    variable = gr23
  [../]
  [./ie23]
    type = ACInterface
    variable = gr23
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk23]
    type = ACGrGrPoly
    variable = gr23
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time24]
    type = TimeDerivative
    variable = gr24
  [../]
  [./ie24]
    type = ACInterface
    variable = gr24
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk24]
    type = ACGrGrPoly
    variable = gr24
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time25]
    type = TimeDerivative
    variable = gr25
  [../]
  [./ie25]
    type = ACInterface
    variable = gr25
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk25]
    type = ACGrGrPoly
    variable = gr25
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time26]
    type = TimeDerivative
    variable = gr26
  [../]
  [./ie26]
    type = ACInterface
    variable = gr26
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk26]
    type = ACGrGrPoly
    variable = gr26
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time27]
    type = TimeDerivative
    variable = gr27
  [../]
  [./ie27]
    type = ACInterface
    variable = gr27
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk27]
    type = ACGrGrPoly
    variable = gr27
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time28]
    type = TimeDerivative
    variable = gr28
  [../]
  [./ie28]
    type = ACInterface
    variable = gr28
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk28]
    type = ACGrGrPoly
    variable = gr28
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time29]
    type = TimeDerivative
    variable = gr29
  [../]
  [./ie29]
    type = ACInterface
    variable = gr29
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk29]
    type = ACGrGrPoly
    variable = gr29
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time30]
    type = TimeDerivative
    variable = gr30
  [../]
  [./ie30]
    type = ACInterface
    variable = gr30
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk30]
    type = ACGrGrPoly
    variable = gr30
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time31]
    type = TimeDerivative
    variable = gr31
  [../]
  [./ie31]
    type = ACInterface
    variable = gr31
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk31]
    type = ACGrGrPoly
    variable = gr31
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time32]
    type = TimeDerivative
    variable = gr32
  [../]
  [./ie32]
    type = ACInterface
    variable = gr32
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk32]
    type = ACGrGrPoly
    variable = gr32
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time33]
    type = TimeDerivative
    variable = gr33
  [../]
  [./ie33]
    type = ACInterface
    variable = gr33
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk33]
    type = ACGrGrPoly
    variable = gr33
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time34]
    type = TimeDerivative
    variable = gr34
  [../]
  [./ie34]
    type = ACInterface
    variable = gr34
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk34]
    type = ACGrGrPoly
    variable = gr34
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time35]
    type = TimeDerivative
    variable = gr35
  [../]
  [./ie35]
    type = ACInterface
    variable = gr35
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk35]
    type = ACGrGrPoly
    variable = gr35
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time36]
    type = TimeDerivative
    variable = gr36
  [../]
  [./ie36]
    type = ACInterface
    variable = gr36
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk36]
    type = ACGrGrPoly
    variable = gr36
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time37]
    type = TimeDerivative
    variable = gr37
  [../]
  [./ie37]
    type = ACInterface
    variable = gr37
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk37]
    type = ACGrGrPoly
    variable = gr37
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time38]
    type = TimeDerivative
    variable = gr38
  [../]
  [./ie38]
    type = ACInterface
    variable = gr38
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk38]
    type = ACGrGrPoly
    variable = gr38
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time39]
    type = TimeDerivative
    variable = gr39
  [../]
  [./ie39]
    type = ACInterface
    variable = gr39
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk39]
    type = ACGrGrPoly
    variable = gr39
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time40]
    type = TimeDerivative
    variable = gr40
  [../]
  [./ie40]
    type = ACInterface
    variable = gr40
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk40]
    type = ACGrGrPoly
    variable = gr40
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time41]
    type = TimeDerivative
    variable = gr41
  [../]
  [./ie41]
    type = ACInterface
    variable = gr41
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk41]
    type = ACGrGrPoly
    variable = gr41
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time42]
    type = TimeDerivative
    variable = gr42
  [../]
  [./ie42]
    type = ACInterface
    variable = gr42
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk42]
    type = ACGrGrPoly
    variable = gr42
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time43]
    type = TimeDerivative
    variable = gr43
  [../]
  [./ie43]
    type = ACInterface
    variable = gr43
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk43]
    type = ACGrGrPoly
    variable = gr43
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time44]
    type = TimeDerivative
    variable = gr44
  [../]
  [./ie44]
    type = ACInterface
    variable = gr44
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk44]
    type = ACGrGrPoly
    variable = gr44
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time45]
    type = TimeDerivative
    variable = gr45
  [../]
  [./ie45]
    type = ACInterface
    variable = gr45
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk45]
    type = ACGrGrPoly
    variable = gr45
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time46]
    type = TimeDerivative
    variable = gr46
  [../]
  [./ie46]
    type = ACInterface
    variable = gr46
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk46]
    type = ACGrGrPoly
    variable = gr46
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time47]
    type = TimeDerivative
    variable = gr47
  [../]
  [./ie47]
    type = ACInterface
    variable = gr47
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk47]
    type = ACGrGrPoly
    variable = gr47
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time48]
    type = TimeDerivative
    variable = gr48
  [../]
  [./ie48]
    type = ACInterface
    variable = gr48
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk48]
    type = ACGrGrPoly
    variable = gr48
    mob_name = L
    gamma_asymm = 0.0
  [../]

  [./time49]
    type = TimeDerivative
    variable = gr49
  [../]
  [./ie49]
    type = ACInterface
    variable = gr49
    mob_name = L
    kappa_name = kappa
  [../]
  [./bulk49]
    type = ACGrGrPoly
    variable = gr49
    mob_name = L
    gamma_asymm = 0.0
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
  solve_type = NEWTON

  dt = 1e-4
  dtmin = 1e-8
  dtmax = 1e-2
  end_time = 1.0

  [./TimeStepper]
    type = IterationAdaptiveDT
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
    linear_iteration_ratio = 100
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
  perf_graph = true
[]