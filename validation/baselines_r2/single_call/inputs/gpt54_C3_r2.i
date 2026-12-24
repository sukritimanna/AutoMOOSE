# 2D polycrystalline grain-growth with GBEvolution and Voronoi IC

[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 128
  ny = 128
  xmin = 0.0
  xmax = 1.0
  ymin = 0.0
  ymax = 1.0
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 50
  var_name_base = eta
[]

[Variables]
  [./eta0]
  [../]
  [./eta1]
  [../]
  [./eta2]
  [../]
  [./eta3]
  [../]
  [./eta4]
  [../]
  [./eta5]
  [../]
  [./eta6]
  [../]
  [./eta7]
  [../]
  [./eta8]
  [../]
  [./eta9]
  [../]
  [./eta10]
  [../]
  [./eta11]
  [../]
  [./eta12]
  [../]
  [./eta13]
  [../]
  [./eta14]
  [../]
  [./eta15]
  [../]
  [./eta16]
  [../]
  [./eta17]
  [../]
  [./eta18]
  [../]
  [./eta19]
  [../]
  [./eta20]
  [../]
  [./eta21]
  [../]
  [./eta22]
  [../]
  [./eta23]
  [../]
  [./eta24]
  [../]
  [./eta25]
  [../]
  [./eta26]
  [../]
  [./eta27]
  [../]
  [./eta28]
  [../]
  [./eta29]
  [../]
  [./eta30]
  [../]
  [./eta31]
  [../]
  [./eta32]
  [../]
  [./eta33]
  [../]
  [./eta34]
  [../]
  [./eta35]
  [../]
  [./eta36]
  [../]
  [./eta37]
  [../]
  [./eta38]
  [../]
  [./eta39]
  [../]
  [./eta40]
  [../]
  [./eta41]
  [../]
  [./eta42]
  [../]
  [./eta43]
  [../]
  [./eta44]
  [../]
  [./eta45]
  [../]
  [./eta46]
  [../]
  [./eta47]
  [../]
  [./eta48]
  [../]
  [./eta49]
  [../]
[]

[ICs]
  [./PolyIC]
    type = PolycrystalVoronoi
    grain_num = 50
    op_num = 50
    rand_seed = 12345
    columnar_3D = false
  [../]
[]

[BCs]
  [./Periodic]
    [./left_right]
      auto_direction = 'x'
    [../]
    [./bottom_top]
      auto_direction = 'y'
    [../]
  [../]
[]

[Materials]
  [./gb]
    type = GBEvolution
    T = 500
    wGB = 1.0
    mob0 = 1.0
    Q = 0.0
    GBmob0 = 1.0
    GBQ = 0.0
  [../]
[]

[Kernels]
  [./time]
    type = TimeDerivative
    variable = eta0
  [../]
  [./time1]
    type = TimeDerivative
    variable = eta1
  [../]
  [./time2]
    type = TimeDerivative
    variable = eta2
  [../]
  [./time3]
    type = TimeDerivative
    variable = eta3
  [../]
  [./time4]
    type = TimeDerivative
    variable = eta4
  [../]
  [./time5]
    type = TimeDerivative
    variable = eta5
  [../]
  [./time6]
    type = TimeDerivative
    variable = eta6
  [../]
  [./time7]
    type = TimeDerivative
    variable = eta7
  [../]
  [./time8]
    type = TimeDerivative
    variable = eta8
  [../]
  [./time9]
    type = TimeDerivative
    variable = eta9
  [../]
  [./time10]
    type = TimeDerivative
    variable = eta10
  [../]
  [./time11]
    type = TimeDerivative
    variable = eta11
  [../]
  [./time12]
    type = TimeDerivative
    variable = eta12
  [../]
  [./time13]
    type = TimeDerivative
    variable = eta13
  [../]
  [./time14]
    type = TimeDerivative
    variable = eta14
  [../]
  [./time15]
    type = TimeDerivative
    variable = eta15
  [../]
  [./time16]
    type = TimeDerivative
    variable = eta16
  [../]
  [./time17]
    type = TimeDerivative
    variable = eta17
  [../]
  [./time18]
    type = TimeDerivative
    variable = eta18
  [../]
  [./time19]
    type = TimeDerivative
    variable = eta19
  [../]
  [./time20]
    type = TimeDerivative
    variable = eta20
  [../]
  [./time21]
    type = TimeDerivative
    variable = eta21
  [../]
  [./time22]
    type = TimeDerivative
    variable = eta22
  [../]
  [./time23]
    type = TimeDerivative
    variable = eta23
  [../]
  [./time24]
    type = TimeDerivative
    variable = eta24
  [../]
  [./time25]
    type = TimeDerivative
    variable = eta25
  [../]
  [./time26]
    type = TimeDerivative
    variable = eta26
  [../]
  [./time27]
    type = TimeDerivative
    variable = eta27
  [../]
  [./time28]
    type = TimeDerivative
    variable = eta28
  [../]
  [./time29]
    type = TimeDerivative
    variable = eta29
  [../]
  [./time30]
    type = TimeDerivative
    variable = eta30
  [../]
  [./time31]
    type = TimeDerivative
    variable = eta31
  [../]
  [./time32]
    type = TimeDerivative
    variable = eta32
  [../]
  [./time33]
    type = TimeDerivative
    variable = eta33
  [../]
  [./time34]
    type = TimeDerivative
    variable = eta34
  [../]
  [./time35]
    type = TimeDerivative
    variable = eta35
  [../]
  [./time36]
    type = TimeDerivative
    variable = eta36
  [../]
  [./time37]
    type = TimeDerivative
    variable = eta37
  [../]
  [./time38]
    type = TimeDerivative
    variable = eta38
  [../]
  [./time39]
    type = TimeDerivative
    variable = eta39
  [../]
  [./time40]
    type = TimeDerivative
    variable = eta40
  [../]
  [./time41]
    type = TimeDerivative
    variable = eta41
  [../]
  [./time42]
    type = TimeDerivative
    variable = eta42
  [../]
  [./time43]
    type = TimeDerivative
    variable = eta43
  [../]
  [./time44]
    type = TimeDerivative
    variable = eta44
  [../]
  [./time45]
    type = TimeDerivative
    variable = eta45
  [../]
  [./time46]
    type = TimeDerivative
    variable = eta46
  [../]
  [./time47]
    type = TimeDerivative
    variable = eta47
  [../]
  [./time48]
    type = TimeDerivative
    variable = eta48
  [../]
  [./time49]
    type = TimeDerivative
    variable = eta49
  [../]

  [./ACBulk]
    type = ACGrGrPoly
    variable = eta0
  [../]
  [./ACBulk1]
    type = ACGrGrPoly
    variable = eta1
  [../]
  [./ACBulk2]
    type = ACGrGrPoly
    variable = eta2
  [../]
  [./ACBulk3]
    type = ACGrGrPoly
    variable = eta3
  [../]
  [./ACBulk4]
    type = ACGrGrPoly
    variable = eta4
  [../]
  [./ACBulk5]
    type = ACGrGrPoly
    variable = eta5
  [../]
  [./ACBulk6]
    type = ACGrGrPoly
    variable = eta6
  [../]
  [./ACBulk7]
    type = ACGrGrPoly
    variable = eta7
  [../]
  [./ACBulk8]
    type = ACGrGrPoly
    variable = eta8
  [../]
  [./ACBulk9]
    type = ACGrGrPoly
    variable = eta9
  [../]
  [./ACBulk10]
    type = ACGrGrPoly
    variable = eta10
  [../]
  [./ACBulk11]
    type = ACGrGrPoly
    variable = eta11
  [../]
  [./ACBulk12]
    type = ACGrGrPoly
    variable = eta12
  [../]
  [./ACBulk13]
    type = ACGrGrPoly
    variable = eta13
  [../]
  [./ACBulk14]
    type = ACGrGrPoly
    variable = eta14
  [../]
  [./ACBulk15]
    type = ACGrGrPoly
    variable = eta15
  [../]
  [./ACBulk16]
    type = ACGrGrPoly
    variable = eta16
  [../]
  [./ACBulk17]
    type = ACGrGrPoly
    variable = eta17
  [../]
  [./ACBulk18]
    type = ACGrGrPoly
    variable = eta18
  [../]
  [./ACBulk19]
    type = ACGrGrPoly
    variable = eta19
  [../]
  [./ACBulk20]
    type = ACGrGrPoly
    variable = eta20
  [../]
  [./ACBulk21]
    type = ACGrGrPoly
    variable = eta21
  [../]
  [./ACBulk22]
    type = ACGrGrPoly
    variable = eta22
  [../]
  [./ACBulk23]
    type = ACGrGrPoly
    variable = eta23
  [../]
  [./ACBulk24]
    type = ACGrGrPoly
    variable = eta24
  [../]
  [./ACBulk25]
    type = ACGrGrPoly
    variable = eta25
  [../]
  [./ACBulk26]
    type = ACGrGrPoly
    variable = eta26
  [../]
  [./ACBulk27]
    type = ACGrGrPoly
    variable = eta27
  [../]
  [./ACBulk28]
    type = ACGrGrPoly
    variable = eta28
  [../]
  [./ACBulk29]
    type = ACGrGrPoly
    variable = eta29
  [../]
  [./ACBulk30]
    type = ACGrGrPoly
    variable = eta30
  [../]
  [./ACBulk31]
    type = ACGrGrPoly
    variable = eta31
  [../]
  [./ACBulk32]
    type = ACGrGrPoly
    variable = eta32
  [../]
  [./ACBulk33]
    type = ACGrGrPoly
    variable = eta33
  [../]
  [./ACBulk34]
    type = ACGrGrPoly
    variable = eta34
  [../]
  [./ACBulk35]
    type = ACGrGrPoly
    variable = eta35
  [../]
  [./ACBulk36]
    type = ACGrGrPoly
    variable = eta36
  [../]
  [./ACBulk37]
    type = ACGrGrPoly
    variable = eta37
  [../]
  [./ACBulk38]
    type = ACGrGrPoly
    variable = eta38
  [../]
  [./ACBulk39]
    type = ACGrGrPoly
    variable = eta39
  [../]
  [./ACBulk40]
    type = ACGrGrPoly
    variable = eta40
  [../]
  [./ACBulk41]
    type = ACGrGrPoly
    variable = eta41
  [../]
  [./ACBulk42]
    type = ACGrGrPoly
    variable = eta42
  [../]
  [./ACBulk43]
    type = ACGrGrPoly
    variable = eta43
  [../]
  [./ACBulk44]
    type = ACGrGrPoly
    variable = eta44
  [../]
  [./ACBulk45]
    type = ACGrGrPoly
    variable = eta45
  [../]
  [./ACBulk46]
    type = ACGrGrPoly
    variable = eta46
  [../]
  [./ACBulk47]
    type = ACGrGrPoly
    variable = eta47
  [../]
  [./ACBulk48]
    type = ACGrGrPoly
    variable = eta48
  [../]
  [./ACBulk49]
    type = ACGrGrPoly
    variable = eta49
  [../]

  [./ACInt]
    type = ACInterface
    variable = eta0
  [../]
  [./ACInt1]
    type = ACInterface
    variable = eta1
  [../]
  [./ACInt2]
    type = ACInterface
    variable = eta2
  [../]
  [./ACInt3]
    type = ACInterface
    variable = eta3
  [../]
  [./ACInt4]
    type = ACInterface
    variable = eta4
  [../]
  [./ACInt5]
    type = ACInterface
    variable = eta5
  [../]
  [./ACInt6]
    type = ACInterface
    variable = eta6
  [../]
  [./ACInt7]
    type = ACInterface
    variable = eta7
  [../]
  [./ACInt8]
    type = ACInterface
    variable = eta8
  [../]
  [./ACInt9]
    type = ACInterface
    variable = eta9
  [../]
  [./ACInt10]
    type = ACInterface
    variable = eta10
  [../]
  [./ACInt11]
    type = ACInterface
    variable = eta11
  [../]
  [./ACInt12]
    type = ACInterface
    variable = eta12
  [../]
  [./ACInt13]
    type = ACInterface
    variable = eta13
  [../]
  [./ACInt14]
    type = ACInterface
    variable = eta14
  [../]
  [./ACInt15]
    type = ACInterface
    variable = eta15
  [../]
  [./ACInt16]
    type = ACInterface
    variable = eta16
  [../]
  [./ACInt17]
    type = ACInterface
    variable = eta17
  [../]
  [./ACInt18]
    type = ACInterface
    variable = eta18
  [../]
  [./ACInt19]
    type = ACInterface
    variable = eta19
  [../]
  [./ACInt20]
    type = ACInterface
    variable = eta20
  [../]
  [./ACInt21]
    type = ACInterface
    variable = eta21
  [../]
  [./ACInt22]
    type = ACInterface
    variable = eta22
  [../]
  [./ACInt23]
    type = ACInterface
    variable = eta23
  [../]
  [./ACInt24]
    type = ACInterface
    variable = eta24
  [../]
  [./ACInt25]
    type = ACInterface
    variable = eta25
  [../]
  [./ACInt26]
    type = ACInterface
    variable = eta26
  [../]
  [./ACInt27]
    type = ACInterface
    variable = eta27
  [../]
  [./ACInt28]
    type = ACInterface
    variable = eta28
  [../]
  [./ACInt29]
    type = ACInterface
    variable = eta29
  [../]
  [./ACInt30]
    type = ACInterface
    variable = eta30
  [../]
  [./ACInt31]
    type = ACInterface
    variable = eta31
  [../]
  [./ACInt32]
    type = ACInterface
    variable = eta32
  [../]
  [./ACInt33]
    type = ACInterface
    variable = eta33
  [../]
  [./ACInt34]
    type = ACInterface
    variable = eta34
  [../]
  [./ACInt35]
    type = ACInterface
    variable = eta35
  [../]
  [./ACInt36]
    type = ACInterface
    variable = eta36
  [../]
  [./ACInt37]
    type = ACInterface
    variable = eta37
  [../]
  [./ACInt38]
    type = ACInterface
    variable = eta38
  [../]
  [./ACInt39]
    type = ACInterface
    variable = eta39
  [../]
  [./ACInt40]
    type = ACInterface
    variable = eta40
  [../]
  [./ACInt41]
    type = ACInterface
    variable = eta41
  [../]
  [./ACInt42]
    type = ACInterface
    variable = eta42
  [../]
  [./ACInt43]
    type = ACInterface
    variable = eta43
  [../]
  [./ACInt44]
    type = ACInterface
    variable = eta44
  [../]
  [./ACInt45]
    type = ACInterface
    variable = eta45
  [../]
  [./ACInt46]
    type = ACInterface
    variable = eta46
  [../]
  [./ACInt47]
    type = ACInterface
    variable = eta47
  [../]
  [./ACInt48]
    type = ACInterface
    variable = eta48
  [../]
  [./ACInt49]
    type = ACInterface
    variable = eta49
  [../]
[]

[Executioner]
  type = Transient
  solve_type = NEWTON
  scheme = bdf2
  l_tol = 1e-6
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  dt = 1e-3
  end_time = 10.0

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
  csv = false
[]