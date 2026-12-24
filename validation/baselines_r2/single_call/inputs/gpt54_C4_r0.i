[Mesh]
  [gen]
    type = GeneratedMeshGenerator
    dim = 2
    nx = 128
    ny = 128
    xmin = 0.0
    xmax = 1.0
    ymin = 0.0
    ymax = 1.0
  []
  [periodic]
    type = ParsedGenerateSideset
    input = gen
    combinatorial_geometry = 'x==0 || x==1 || y==0 || y==1'
    new_sideset_name = 'outer'
  []
  [mesh]
    type = MeshGeneratorMesh
    input = periodic
  []
[]

[GlobalParams]
  op_num = 50
  var_name_base = gr
[]

[Variables]
  [gr0]
  []
  [gr1]
  []
  [gr2]
  []
  [gr3]
  []
  [gr4]
  []
  [gr5]
  []
  [gr6]
  []
  [gr7]
  []
  [gr8]
  []
  [gr9]
  []
  [gr10]
  []
  [gr11]
  []
  [gr12]
  []
  [gr13]
  []
  [gr14]
  []
  [gr15]
  []
  [gr16]
  []
  [gr17]
  []
  [gr18]
  []
  [gr19]
  []
  [gr20]
  []
  [gr21]
  []
  [gr22]
  []
  [gr23]
  []
  [gr24]
  []
  [gr25]
  []
  [gr26]
  []
  [gr27]
  []
  [gr28]
  []
  [gr29]
  []
  [gr30]
  []
  [gr31]
  []
  [gr32]
  []
  [gr33]
  []
  [gr34]
  []
  [gr35]
  []
  [gr36]
  []
  [gr37]
  []
  [gr38]
  []
  [gr39]
  []
  [gr40]
  []
  [gr41]
  []
  [gr42]
  []
  [gr43]
  []
  [gr44]
  []
  [gr45]
  []
  [gr46]
  []
  [gr47]
  []
  [gr48]
  []
  [gr49]
  []
[]

[ICs]
  [PolyIC]
    type = PolycrystalVoronoi
    variable = gr0
    op_num = 50
    rand_seed = 12345
    grain_num = 50
    columnar_3D = false
  []
[]

[BCs]
  [Periodic]
    [all]
      variable = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
      auto_direction = 'x y'
    []
  []
[]

[Materials]
  [gb]
    type = GBEvolution
    T = 525
    wGB = 1.0
    sigmaGB = 1.0
    GBmob0 = 1.0
    Q = 0.23
    molar_volume = 1.0
  []
[]

[Kernels]
  [time]
    type = TimeDerivative
    variable = gr0
  []
  [eta0]
    type = ACGrGrPoly
    variable = gr0
  []
  [time1]
    type = TimeDerivative
    variable = gr1
  []
  [eta1]
    type = ACGrGrPoly
    variable = gr1
  []
  [time2]
    type = TimeDerivative
    variable = gr2
  []
  [eta2]
    type = ACGrGrPoly
    variable = gr2
  []
  [time3]
    type = TimeDerivative
    variable = gr3
  []
  [eta3]
    type = ACGrGrPoly
    variable = gr3
  []
  [time4]
    type = TimeDerivative
    variable = gr4
  []
  [eta4]
    type = ACGrGrPoly
    variable = gr4
  []
  [time5]
    type = TimeDerivative
    variable = gr5
  []
  [eta5]
    type = ACGrGrPoly
    variable = gr5
  []
  [time6]
    type = TimeDerivative
    variable = gr6
  []
  [eta6]
    type = ACGrGrPoly
    variable = gr6
  []
  [time7]
    type = TimeDerivative
    variable = gr7
  []
  [eta7]
    type = ACGrGrPoly
    variable = gr7
  []
  [time8]
    type = TimeDerivative
    variable = gr8
  []
  [eta8]
    type = ACGrGrPoly
    variable = gr8
  []
  [time9]
    type = TimeDerivative
    variable = gr9
  []
  [eta9]
    type = ACGrGrPoly
    variable = gr9
  []
  [time10]
    type = TimeDerivative
    variable = gr10
  []
  [eta10]
    type = ACGrGrPoly
    variable = gr10
  []
  [time11]
    type = TimeDerivative
    variable = gr11
  []
  [eta11]
    type = ACGrGrPoly
    variable = gr11
  []
  [time12]
    type = TimeDerivative
    variable = gr12
  []
  [eta12]
    type = ACGrGrPoly
    variable = gr12
  []
  [time13]
    type = TimeDerivative
    variable = gr13
  []
  [eta13]
    type = ACGrGrPoly
    variable = gr13
  []
  [time14]
    type = TimeDerivative
    variable = gr14
  []
  [eta14]
    type = ACGrGrPoly
    variable = gr14
  []
  [time15]
    type = TimeDerivative
    variable = gr15
  []
  [eta15]
    type = ACGrGrPoly
    variable = gr15
  []
  [time16]
    type = TimeDerivative
    variable = gr16
  []
  [eta16]
    type = ACGrGrPoly
    variable = gr16
  []
  [time17]
    type = TimeDerivative
    variable = gr17
  []
  [eta17]
    type = ACGrGrPoly
    variable = gr17
  []
  [time18]
    type = TimeDerivative
    variable = gr18
  []
  [eta18]
    type = ACGrGrPoly
    variable = gr18
  []
  [time19]
    type = TimeDerivative
    variable = gr19
  []
  [eta19]
    type = ACGrGrPoly
    variable = gr19
  []
  [time20]
    type = TimeDerivative
    variable = gr20
  []
  [eta20]
    type = ACGrGrPoly
    variable = gr20
  []
  [time21]
    type = TimeDerivative
    variable = gr21
  []
  [eta21]
    type = ACGrGrPoly
    variable = gr21
  []
  [time22]
    type = TimeDerivative
    variable = gr22
  []
  [eta22]
    type = ACGrGrPoly
    variable = gr22
  []
  [time23]
    type = TimeDerivative
    variable = gr23
  []
  [eta23]
    type = ACGrGrPoly
    variable = gr23
  []
  [time24]
    type = TimeDerivative
    variable = gr24
  []
  [eta24]
    type = ACGrGrPoly
    variable = gr24
  []
  [time25]
    type = TimeDerivative
    variable = gr25
  []
  [eta25]
    type = ACGrGrPoly
    variable = gr25
  []
  [time26]
    type = TimeDerivative
    variable = gr26
  []
  [eta26]
    type = ACGrGrPoly
    variable = gr26
  []
  [time27]
    type = TimeDerivative
    variable = gr27
  []
  [eta27]
    type = ACGrGrPoly
    variable = gr27
  []
  [time28]
    type = TimeDerivative
    variable = gr28
  []
  [eta28]
    type = ACGrGrPoly
    variable = gr28
  []
  [time29]
    type = TimeDerivative
    variable = gr29
  []
  [eta29]
    type = ACGrGrPoly
    variable = gr29
  []
  [time30]
    type = TimeDerivative
    variable = gr30
  []
  [eta30]
    type = ACGrGrPoly
    variable = gr30
  []
  [time31]
    type = TimeDerivative
    variable = gr31
  []
  [eta31]
    type = ACGrGrPoly
    variable = gr31
  []
  [time32]
    type = TimeDerivative
    variable = gr32
  []
  [eta32]
    type = ACGrGrPoly
    variable = gr32
  []
  [time33]
    type = TimeDerivative
    variable = gr33
  []
  [eta33]
    type = ACGrGrPoly
    variable = gr33
  []
  [time34]
    type = TimeDerivative
    variable = gr34
  []
  [eta34]
    type = ACGrGrPoly
    variable = gr34
  []
  [time35]
    type = TimeDerivative
    variable = gr35
  []
  [eta35]
    type = ACGrGrPoly
    variable = gr35
  []
  [time36]
    type = TimeDerivative
    variable = gr36
  []
  [eta36]
    type = ACGrGrPoly
    variable = gr36
  []
  [time37]
    type = TimeDerivative
    variable = gr37
  []
  [eta37]
    type = ACGrGrPoly
    variable = gr37
  []
  [time38]
    type = TimeDerivative
    variable = gr38
  []
  [eta38]
    type = ACGrGrPoly
    variable = gr38
  []
  [time39]
    type = TimeDerivative
    variable = gr39
  []
  [eta39]
    type = ACGrGrPoly
    variable = gr39
  []
  [time40]
    type = TimeDerivative
    variable = gr40
  []
  [eta40]
    type = ACGrGrPoly
    variable = gr40
  []
  [time41]
    type = TimeDerivative
    variable = gr41
  []
  [eta41]
    type = ACGrGrPoly
    variable = gr41
  []
  [time42]
    type = TimeDerivative
    variable = gr42
  []
  [eta42]
    type = ACGrGrPoly
    variable = gr42
  []
  [time43]
    type = TimeDerivative
    variable = gr43
  []
  [eta43]
    type = ACGrGrPoly
    variable = gr43
  []
  [time44]
    type = TimeDerivative
    variable = gr44
  []
  [eta44]
    type = ACGrGrPoly
    variable = gr44
  []
  [time45]
    type = TimeDerivative
    variable = gr45
  []
  [eta45]
    type = ACGrGrPoly
    variable = gr45
  []
  [time46]
    type = TimeDerivative
    variable = gr46
  []
  [eta46]
    type = ACGrGrPoly
    variable = gr46
  []
  [time47]
    type = TimeDerivative
    variable = gr47
  []
  [eta47]
    type = ACGrGrPoly
    variable = gr47
  []
  [time48]
    type = TimeDerivative
    variable = gr48
  []
  [eta48]
    type = ACGrGrPoly
    variable = gr48
  []
  [time49]
    type = TimeDerivative
    variable = gr49
  []
  [eta49]
    type = ACGrGrPoly
    variable = gr49
  []
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-11
  l_tol = 1e-6
  start_time = 0.0
  end_time = 100.0
  dt = 1e-3
  automatic_scaling = true
  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 1e-3
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
    dt_min = 1e-6
    dt_max = 1.0
  []
[]

[Outputs]
  exodus = true
  csv = true
[]