# 2D polycrystalline grain-growth with GBEvolution and Voronoi IC
# Directly runnable MOOSE phase_field input

[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 96
  ny = 96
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
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta1]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta2]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta3]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta4]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta5]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta6]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta7]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta8]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta9]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta10]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta11]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta12]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta13]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta14]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta15]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta16]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta17]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta18]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta19]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta20]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta21]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta22]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta23]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta24]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta25]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta26]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta27]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta28]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta29]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta30]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta31]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta32]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta33]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta34]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta35]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta36]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta37]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta38]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta39]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta40]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta41]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta42]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta43]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta44]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta45]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta46]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta47]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta48]
    order = FIRST
    family = LAGRANGE
  [../]
  [./eta49]
    order = FIRST
    family = LAGRANGE
  [../]
[]

[ICs]
  [./voronoi]
    type = PolycrystalVoronoi
    variable = eta0
    op_num = 50
    rand_seed = 12345
    grain_num = 50
    coloring_algorithm = bt
  [../]
[]

[AuxVariables]
  [./bnds]
    order = CONSTANT
    family = MONOMIAL
  [../]
[]

[AuxKernels]
  [./bnds]
    type = BndsCalcAux
    variable = bnds
  [../]
[]

[Functions]
[]

[UserObjects]
  [./grain_growth]
    type = GBEvolution
    T = 550
    wGB = 1.0
    length_scale = 1.0
    time_scale = 1.0
    GBmob0 = 1.0
    Q = 0.0
    GBenergy = 1.0
  [../]
[]

[Kernels]
  [./time_eta0]
    type = TimeDerivative
    variable = eta0
  [../]
  [./ie_eta0]
    type = ACGrGrPoly
    variable = eta0
    v = 'eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta1]
    type = TimeDerivative
    variable = eta1
  [../]
  [./ie_eta1]
    type = ACGrGrPoly
    variable = eta1
    v = 'eta0 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta2]
    type = TimeDerivative
    variable = eta2
  [../]
  [./ie_eta2]
    type = ACGrGrPoly
    variable = eta2
    v = 'eta0 eta1 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta3]
    type = TimeDerivative
    variable = eta3
  [../]
  [./ie_eta3]
    type = ACGrGrPoly
    variable = eta3
    v = 'eta0 eta1 eta2 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta4]
    type = TimeDerivative
    variable = eta4
  [../]
  [./ie_eta4]
    type = ACGrGrPoly
    variable = eta4
    v = 'eta0 eta1 eta2 eta3 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta5]
    type = TimeDerivative
    variable = eta5
  [../]
  [./ie_eta5]
    type = ACGrGrPoly
    variable = eta5
    v = 'eta0 eta1 eta2 eta3 eta4 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta6]
    type = TimeDerivative
    variable = eta6
  [../]
  [./ie_eta6]
    type = ACGrGrPoly
    variable = eta6
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta7]
    type = TimeDerivative
    variable = eta7
  [../]
  [./ie_eta7]
    type = ACGrGrPoly
    variable = eta7
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta8]
    type = TimeDerivative
    variable = eta8
  [../]
  [./ie_eta8]
    type = ACGrGrPoly
    variable = eta8
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta9]
    type = TimeDerivative
    variable = eta9
  [../]
  [./ie_eta9]
    type = ACGrGrPoly
    variable = eta9
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta10]
    type = TimeDerivative
    variable = eta10
  [../]
  [./ie_eta10]
    type = ACGrGrPoly
    variable = eta10
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta11]
    type = TimeDerivative
    variable = eta11
  [../]
  [./ie_eta11]
    type = ACGrGrPoly
    variable = eta11
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta12]
    type = TimeDerivative
    variable = eta12
  [../]
  [./ie_eta12]
    type = ACGrGrPoly
    variable = eta12
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta13]
    type = TimeDerivative
    variable = eta13
  [../]
  [./ie_eta13]
    type = ACGrGrPoly
    variable = eta13
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta14]
    type = TimeDerivative
    variable = eta14
  [../]
  [./ie_eta14]
    type = ACGrGrPoly
    variable = eta14
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta15]
    type = TimeDerivative
    variable = eta15
  [../]
  [./ie_eta15]
    type = ACGrGrPoly
    variable = eta15
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta16]
    type = TimeDerivative
    variable = eta16
  [../]
  [./ie_eta16]
    type = ACGrGrPoly
    variable = eta16
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta17]
    type = TimeDerivative
    variable = eta17
  [../]
  [./ie_eta17]
    type = ACGrGrPoly
    variable = eta17
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta18]
    type = TimeDerivative
    variable = eta18
  [../]
  [./ie_eta18]
    type = ACGrGrPoly
    variable = eta18
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta19]
    type = TimeDerivative
    variable = eta19
  [../]
  [./ie_eta19]
    type = ACGrGrPoly
    variable = eta19
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta20]
    type = TimeDerivative
    variable = eta20
  [../]
  [./ie_eta20]
    type = ACGrGrPoly
    variable = eta20
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta21]
    type = TimeDerivative
    variable = eta21
  [../]
  [./ie_eta21]
    type = ACGrGrPoly
    variable = eta21
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta22]
    type = TimeDerivative
    variable = eta22
  [../]
  [./ie_eta22]
    type = ACGrGrPoly
    variable = eta22
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta23]
    type = TimeDerivative
    variable = eta23
  [../]
  [./ie_eta23]
    type = ACGrGrPoly
    variable = eta23
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta24]
    type = TimeDerivative
    variable = eta24
  [../]
  [./ie_eta24]
    type = ACGrGrPoly
    variable = eta24
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta25]
    type = TimeDerivative
    variable = eta25
  [../]
  [./ie_eta25]
    type = ACGrGrPoly
    variable = eta25
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta26]
    type = TimeDerivative
    variable = eta26
  [../]
  [./ie_eta26]
    type = ACGrGrPoly
    variable = eta26
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta27]
    type = TimeDerivative
    variable = eta27
  [../]
  [./ie_eta27]
    type = ACGrGrPoly
    variable = eta27
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta28]
    type = TimeDerivative
    variable = eta28
  [../]
  [./ie_eta28]
    type = ACGrGrPoly
    variable = eta28
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta29]
    type = TimeDerivative
    variable = eta29
  [../]
  [./ie_eta29]
    type = ACGrGrPoly
    variable = eta29
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta30]
    type = TimeDerivative
    variable = eta30
  [../]
  [./ie_eta30]
    type = ACGrGrPoly
    variable = eta30
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta31]
    type = TimeDerivative
    variable = eta31
  [../]
  [./ie_eta31]
    type = ACGrGrPoly
    variable = eta31
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta32]
    type = TimeDerivative
    variable = eta32
  [../]
  [./ie_eta32]
    type = ACGrGrPoly
    variable = eta32
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta33]
    type = TimeDerivative
    variable = eta33
  [../]
  [./ie_eta33]
    type = ACGrGrPoly
    variable = eta33
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta34]
    type = TimeDerivative
    variable = eta34
  [../]
  [./ie_eta34]
    type = ACGrGrPoly
    variable = eta34
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta35]
    type = TimeDerivative
    variable = eta35
  [../]
  [./ie_eta35]
    type = ACGrGrPoly
    variable = eta35
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta36]
    type = TimeDerivative
    variable = eta36
  [../]
  [./ie_eta36]
    type = ACGrGrPoly
    variable = eta36
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta37]
    type = TimeDerivative
    variable = eta37
  [../]
  [./ie_eta37]
    type = ACGrGrPoly
    variable = eta37
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta38]
    type = TimeDerivative
    variable = eta38
  [../]
  [./ie_eta38]
    type = ACGrGrPoly
    variable = eta38
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta39]
    type = TimeDerivative
    variable = eta39
  [../]
  [./ie_eta39]
    type = ACGrGrPoly
    variable = eta39
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta40]
    type = TimeDerivative
    variable = eta40
  [../]
  [./ie_eta40]
    type = ACGrGrPoly
    variable = eta40
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta41]
    type = TimeDerivative
    variable = eta41
  [../]
  [./ie_eta41]
    type = ACGrGrPoly
    variable = eta41
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta42]
    type = TimeDerivative
    variable = eta42
  [../]
  [./ie_eta42]
    type = ACGrGrPoly
    variable = eta42
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta43]
    type = TimeDerivative
    variable = eta43
  [../]
  [./ie_eta43]
    type = ACGrGrPoly
    variable = eta43
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta44 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta44]
    type = TimeDerivative
    variable = eta44
  [../]
  [./ie_eta44]
    type = ACGrGrPoly
    variable = eta44
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta45 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta45]
    type = TimeDerivative
    variable = eta45
  [../]
  [./ie_eta45]
    type = ACGrGrPoly
    variable = eta45
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta46 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta46]
    type = TimeDerivative
    variable = eta46
  [../]
  [./ie_eta46]
    type = ACGrGrPoly
    variable = eta46
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta47 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta47]
    type = TimeDerivative
    variable = eta47
  [../]
  [./ie_eta47]
    type = ACGrGrPoly
    variable = eta47
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta48 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta48]
    type = TimeDerivative
    variable = eta48
  [../]
  [./ie_eta48]
    type = ACGrGrPoly
    variable = eta48
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta49'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]

  [./time_eta49]
    type = TimeDerivative
    variable = eta49
  [../]
  [./ie_eta49]
    type = ACGrGrPoly
    variable = eta49
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48'
    mob_name = L
    kappa_name = kappa
    gamma_asymm = 0.0
  [../]
[]

[Materials]
  [./consts]
    type = GBEvolution
    T = 550
    wGB = 1.0
    length_scale = 1.0
    time_scale = 1.0
    GBmob0 = 1.0
    Q = 0.0
    GBenergy = 1.0
  [../]
[]

[BCs]
  [./left_right]
    type = Periodic
    variable = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    primary = left
    secondary = right
    translation = '1 0 0'
  [../]
  [./bottom_top]
    type = Periodic
    variable = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49'
    primary = bottom
    secondary = top
    translation = '0 1 0'
  [../]
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON

  dt = 1.0e-3
  dtmin = 1.0e-6
  dtmax = 1.0e-1
  end_time = 10.0

  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 1.0e-3
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.25
    cutback_factor = 0.5
    dtmin = 1.0e-6
    dtmax = 1.0e-1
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