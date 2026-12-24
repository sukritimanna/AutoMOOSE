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
    combinatorial_geometry = 'x=0; x=1; y=0; y=1'
    included_subdomains = '0'
    normal = '1 0'
    new_sideset_name = 'left right bottom top'
  []
[]

[GlobalParams]
  op_num = 100
  var_name_base = eta
[]

[Variables]
  [eta0]
  []
  [eta1]
  []
  [eta2]
  []
  [eta3]
  []
  [eta4]
  []
  [eta5]
  []
  [eta6]
  []
  [eta7]
  []
  [eta8]
  []
  [eta9]
  []
  [eta10]
  []
  [eta11]
  []
  [eta12]
  []
  [eta13]
  []
  [eta14]
  []
  [eta15]
  []
  [eta16]
  []
  [eta17]
  []
  [eta18]
  []
  [eta19]
  []
  [eta20]
  []
  [eta21]
  []
  [eta22]
  []
  [eta23]
  []
  [eta24]
  []
  [eta25]
  []
  [eta26]
  []
  [eta27]
  []
  [eta28]
  []
  [eta29]
  []
  [eta30]
  []
  [eta31]
  []
  [eta32]
  []
  [eta33]
  []
  [eta34]
  []
  [eta35]
  []
  [eta36]
  []
  [eta37]
  []
  [eta38]
  []
  [eta39]
  []
  [eta40]
  []
  [eta41]
  []
  [eta42]
  []
  [eta43]
  []
  [eta44]
  []
  [eta45]
  []
  [eta46]
  []
  [eta47]
  []
  [eta48]
  []
  [eta49]
  []
  [eta50]
  []
  [eta51]
  []
  [eta52]
  []
  [eta53]
  []
  [eta54]
  []
  [eta55]
  []
  [eta56]
  []
  [eta57]
  []
  [eta58]
  []
  [eta59]
  []
  [eta60]
  []
  [eta61]
  []
  [eta62]
  []
  [eta63]
  []
  [eta64]
  []
  [eta65]
  []
  [eta66]
  []
  [eta67]
  []
  [eta68]
  []
  [eta69]
  []
  [eta70]
  []
  [eta71]
  []
  [eta72]
  []
  [eta73]
  []
  [eta74]
  []
  [eta75]
  []
  [eta76]
  []
  [eta77]
  []
  [eta78]
  []
  [eta79]
  []
  [eta80]
  []
  [eta81]
  []
  [eta82]
  []
  [eta83]
  []
  [eta84]
  []
  [eta85]
  []
  [eta86]
  []
  [eta87]
  []
  [eta88]
  []
  [eta89]
  []
  [eta90]
  []
  [eta91]
  []
  [eta92]
  []
  [eta93]
  []
  [eta94]
  []
  [eta95]
  []
  [eta96]
  []
  [eta97]
  []
  [eta98]
  []
  [eta99]
  []
[]

[ICs]
  [poly]
    type = PolycrystalVoronoiIC
    variable = eta0
    op_num = 100
    rand_seed = 12345
    coloring_algorithm = bt
    columnar_3D = false
    grain_num = 100
  []
[]

[BCs]
  [periodic_x]
    type = Periodic
    variable = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49 eta50 eta51 eta52 eta53 eta54 eta55 eta56 eta57 eta58 eta59 eta60 eta61 eta62 eta63 eta64 eta65 eta66 eta67 eta68 eta69 eta70 eta71 eta72 eta73 eta74 eta75 eta76 eta77 eta78 eta79 eta80 eta81 eta82 eta83 eta84 eta85 eta86 eta87 eta88 eta89 eta90 eta91 eta92 eta93 eta94 eta95 eta96 eta97 eta98 eta99'
    primary = left
    secondary = right
  []
  [periodic_y]
    type = Periodic
    variable = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49 eta50 eta51 eta52 eta53 eta54 eta55 eta56 eta57 eta58 eta59 eta60 eta61 eta62 eta63 eta64 eta65 eta66 eta67 eta68 eta69 eta70 eta71 eta72 eta73 eta74 eta75 eta76 eta77 eta78 eta79 eta80 eta81 eta82 eta83 eta84 eta85 eta86 eta87 eta88 eta89 eta90 eta91 eta92 eta93 eta94 eta95 eta96 eta97 eta98 eta99'
    primary = bottom
    secondary = top
  []
[]

[Materials]
  [gb]
    type = GBEvolution
    T = 500
    wGB = 1.0
    length_scale = 1.0
    time_scale = 1.0
    GBmob0 = 1.0
    Q = 0.0
  []
[]

[Kernels]
  [time]
    type = TimeDerivative
    variable = eta0
  []
  [ac0]
    type = ACGrGrPoly
    variable = eta0
  []
  [time1]
    type = TimeDerivative
    variable = eta1
  []
  [ac1]
    type = ACGrGrPoly
    variable = eta1
  []
  [time2]
    type = TimeDerivative
    variable = eta2
  []
  [ac2]
    type = ACGrGrPoly
    variable = eta2
  []
  [time3]
    type = TimeDerivative
    variable = eta3
  []
  [ac3]
    type = ACGrGrPoly
    variable = eta3
  []
  [time4]
    type = TimeDerivative
    variable = eta4
  []
  [ac4]
    type = ACGrGrPoly
    variable = eta4
  []
  [time5]
    type = TimeDerivative
    variable = eta5
  []
  [ac5]
    type = ACGrGrPoly
    variable = eta5
  []
  [time6]
    type = TimeDerivative
    variable = eta6
  []
  [ac6]
    type = ACGrGrPoly
    variable = eta6
  []
  [time7]
    type = TimeDerivative
    variable = eta7
  []
  [ac7]
    type = ACGrGrPoly
    variable = eta7
  []
  [time8]
    type = TimeDerivative
    variable = eta8
  []
  [ac8]
    type = ACGrGrPoly
    variable = eta8
  []
  [time9]
    type = TimeDerivative
    variable = eta9
  []
  [ac9]
    type = ACGrGrPoly
    variable = eta9
  []
  [time10]
    type = TimeDerivative
    variable = eta10
  []
  [ac10]
    type = ACGrGrPoly
    variable = eta10
  []
  [time11]
    type = TimeDerivative
    variable = eta11
  []
  [ac11]
    type = ACGrGrPoly
    variable = eta11
  []
  [time12]
    type = TimeDerivative
    variable = eta12
  []
  [ac12]
    type = ACGrGrPoly
    variable = eta12
  []
  [time13]
    type = TimeDerivative
    variable = eta13
  []
  [ac13]
    type = ACGrGrPoly
    variable = eta13
  []
  [time14]
    type = TimeDerivative
    variable = eta14
  []
  [ac14]
    type = ACGrGrPoly
    variable = eta14
  []
  [time15]
    type = TimeDerivative
    variable = eta15
  []
  [ac15]
    type = ACGrGrPoly
    variable = eta15
  []
  [time16]
    type = TimeDerivative
    variable = eta16
  []
  [ac16]
    type = ACGrGrPoly
    variable = eta16
  []
  [time17]
    type = TimeDerivative
    variable = eta17
  []
  [ac17]
    type = ACGrGrPoly
    variable = eta17
  []
  [time18]
    type = TimeDerivative
    variable = eta18
  []
  [ac18]
    type = ACGrGrPoly
    variable = eta18
  []
  [time19]
    type = TimeDerivative
    variable = eta19
  []
  [ac19]
    type = ACGrGrPoly
    variable = eta19
  []
  [time20]
    type = TimeDerivative
    variable = eta20
  []
  [ac20]
    type = ACGrGrPoly
    variable = eta20
  []
  [time21]
    type = TimeDerivative
    variable = eta21
  []
  [ac21]
    type = ACGrGrPoly
    variable = eta21
  []
  [time22]
    type = TimeDerivative
    variable = eta22
  []
  [ac22]
    type = ACGrGrPoly
    variable = eta22
  []
  [time23]
    type = TimeDerivative
    variable = eta23
  []
  [ac23]
    type = ACGrGrPoly
    variable = eta23
  []
  [time24]
    type = TimeDerivative
    variable = eta24
  []
  [ac24]
    type = ACGrGrPoly
    variable = eta24
  []
  [time25]
    type = TimeDerivative
    variable = eta25
  []
  [ac25]
    type = ACGrGrPoly
    variable = eta25
  []
  [time26]
    type = TimeDerivative
    variable = eta26
  []
  [ac26]
    type = ACGrGrPoly
    variable = eta26
  []
  [time27]
    type = TimeDerivative
    variable = eta27
  []
  [ac27]
    type = ACGrGrPoly
    variable = eta27
  []
  [time28]
    type = TimeDerivative
    variable = eta28
  []
  [ac28]
    type = ACGrGrPoly
    variable = eta28
  []
  [time29]
    type = TimeDerivative
    variable = eta29
  []
  [ac29]
    type = ACGrGrPoly
    variable = eta29
  []
  [time30]
    type = TimeDerivative
    variable = eta30
  []
  [ac30]
    type = ACGrGrPoly
    variable = eta30
  []
  [time31]
    type = TimeDerivative
    variable = eta31
  []
  [ac31]
    type = ACGrGrPoly
    variable = eta31
  []
  [time32]
    type = TimeDerivative
    variable = eta32
  []
  [ac32]
    type = ACGrGrPoly
    variable = eta32
  []
  [time33]
    type = TimeDerivative
    variable = eta33
  []
  [ac33]
    type = ACGrGrPoly
    variable = eta33
  []
  [time34]
    type = TimeDerivative
    variable = eta34
  []
  [ac34]
    type = ACGrGrPoly
    variable = eta34
  []
  [time35]
    type = TimeDerivative
    variable = eta35
  []
  [ac35]
    type = ACGrGrPoly
    variable = eta35
  []
  [time36]
    type = TimeDerivative
    variable = eta36
  []
  [ac36]
    type = ACGrGrPoly
    variable = eta36
  []
  [time37]
    type = TimeDerivative
    variable = eta37
  []
  [ac37]
    type = ACGrGrPoly
    variable = eta37
  []
  [time38]
    type = TimeDerivative
    variable = eta38
  []
  [ac38]
    type = ACGrGrPoly
    variable = eta38
  []
  [time39]
    type = TimeDerivative
    variable = eta39
  []
  [ac39]
    type = ACGrGrPoly
    variable = eta39
  []
  [time40]
    type = TimeDerivative
    variable = eta40
  []
  [ac40]
    type = ACGrGrPoly
    variable = eta40
  []
  [time41]
    type = TimeDerivative
    variable = eta41
  []
  [ac41]
    type = ACGrGrPoly
    variable = eta41
  []
  [time42]
    type = TimeDerivative
    variable = eta42
  []
  [ac42]
    type = ACGrGrPoly
    variable = eta42
  []
  [time43]
    type = TimeDerivative
    variable = eta43
  []
  [ac43]
    type = ACGrGrPoly
    variable = eta43
  []
  [time44]
    type = TimeDerivative
    variable = eta44
  []
  [ac44]
    type = ACGrGrPoly
    variable = eta44
  []
  [time45]
    type = TimeDerivative
    variable = eta45
  []
  [ac45]
    type = ACGrGrPoly
    variable = eta45
  []
  [time46]
    type = TimeDerivative
    variable = eta46
  []
  [ac46]
    type = ACGrGrPoly
    variable = eta46
  []
  [time47]
    type = TimeDerivative
    variable = eta47
  []
  [ac47]
    type = ACGrGrPoly
    variable = eta47
  []
  [time48]
    type = TimeDerivative
    variable = eta48
  []
  [ac48]
    type = ACGrGrPoly
    variable = eta48
  []
  [time49]
    type = TimeDerivative
    variable = eta49
  []
  [ac49]
    type = ACGrGrPoly
    variable = eta49
  []
  [time50]
    type = TimeDerivative
    variable = eta50
  []
  [ac50]
    type = ACGrGrPoly
    variable = eta50
  []
  [time51]
    type = TimeDerivative
    variable = eta51
  []
  [ac51]
    type = ACGrGrPoly
    variable = eta51
  []
  [time52]
    type = TimeDerivative
    variable = eta52
  []
  [ac52]
    type = ACGrGrPoly
    variable = eta52
  []
  [time53]
    type = TimeDerivative
    variable = eta53
  []
  [ac53]
    type = ACGrGrPoly
    variable = eta53
  []
  [time54]
    type = TimeDerivative
    variable = eta54
  []
  [ac54]
    type = ACGrGrPoly
    variable = eta54
  []
  [time55]
    type = TimeDerivative
    variable = eta55
  []
  [ac55]
    type = ACGrGrPoly
    variable = eta55
  []
  [time56]
    type = TimeDerivative
    variable = eta56
  []
  [ac56]
    type = ACGrGrPoly
    variable = eta56
  []
  [time57]
    type = TimeDerivative
    variable = eta57
  []
  [ac57]
    type = ACGrGrPoly
    variable = eta57
  []
  [time58]
    type = TimeDerivative
    variable = eta58
  []
  [ac58]
    type = ACGrGrPoly
    variable = eta58
  []
  [time59]
    type = TimeDerivative
    variable = eta59
  []
  [ac59]
    type = ACGrGrPoly
    variable = eta59
  []
  [time60]
    type = TimeDerivative
    variable = eta60
  []
  [ac60]
    type = ACGrGrPoly
    variable = eta60
  []
  [time61]
    type = TimeDerivative
    variable = eta61
  []
  [ac61]
    type = ACGrGrPoly
    variable = eta61
  []
  [time62]
    type = TimeDerivative
    variable = eta62
  []
  [ac62]
    type = ACGrGrPoly
    variable = eta62
  []
  [time63]
    type = TimeDerivative
    variable = eta63
  []
  [ac63]
    type = ACGrGrPoly
    variable = eta63
  []
  [time64]
    type = TimeDerivative
    variable = eta64
  []
  [ac64]
    type = ACGrGrPoly
    variable = eta64
  []
  [time65]
    type = TimeDerivative
    variable = eta65
  []
  [ac65]
    type = ACGrGrPoly
    variable = eta65
  []
  [time66]
    type = TimeDerivative
    variable = eta66
  []
  [ac66]
    type = ACGrGrPoly
    variable = eta66
  []
  [time67]
    type = TimeDerivative
    variable = eta67
  []
  [ac67]
    type = ACGrGrPoly
    variable = eta67
  []
  [time68]
    type = TimeDerivative
    variable = eta68
  []
  [ac68]
    type = ACGrGrPoly
    variable = eta68
  []
  [time69]
    type = TimeDerivative
    variable = eta69
  []
  [ac69]
    type = ACGrGrPoly
    variable = eta69
  []
  [time70]
    type = TimeDerivative
    variable = eta70
  []
  [ac70]
    type = ACGrGrPoly
    variable = eta70
  []
  [time71]
    type = TimeDerivative
    variable = eta71
  []
  [ac71]
    type = ACGrGrPoly
    variable = eta71
  []
  [time72]
    type = TimeDerivative
    variable = eta72
  []
  [ac72]
    type = ACGrGrPoly
    variable = eta72
  []
  [time73]
    type = TimeDerivative
    variable = eta73
  []
  [ac73]
    type = ACGrGrPoly
    variable = eta73
  []
  [time74]
    type = TimeDerivative
    variable = eta74
  []
  [ac74]
    type = ACGrGrPoly
    variable = eta74
  []
  [time75]
    type = TimeDerivative
    variable = eta75
  []
  [ac75]
    type = ACGrGrPoly
    variable = eta75
  []
  [time76]
    type = TimeDerivative
    variable = eta76
  []
  [ac76]
    type = ACGrGrPoly
    variable = eta76
  []
  [time77]
    type = TimeDerivative
    variable = eta77
  []
  [ac77]
    type = ACGrGrPoly
    variable = eta77
  []
  [time78]
    type = TimeDerivative
    variable = eta78
  []
  [ac78]
    type = ACGrGrPoly
    variable = eta78
  []
  [time79]
    type = TimeDerivative
    variable = eta79
  []
  [ac79]
    type = ACGrGrPoly
    variable = eta79
  []
  [time80]
    type = TimeDerivative
    variable = eta80
  []
  [ac80]
    type = ACGrGrPoly
    variable = eta80
  []
  [time81]
    type = TimeDerivative
    variable = eta81
  []
  [ac81]
    type = ACGrGrPoly
    variable = eta81
  []
  [time82]
    type = TimeDerivative
    variable = eta82
  []
  [ac82]
    type = ACGrGrPoly
    variable = eta82
  []
  [time83]
    type = TimeDerivative
    variable = eta83
  []
  [ac83]
    type = ACGrGrPoly
    variable = eta83
  []
  [time84]
    type = TimeDerivative
    variable = eta84
  []
  [ac84]
    type = ACGrGrPoly
    variable = eta84
  []
  [time85]
    type = TimeDerivative
    variable = eta85
  []
  [ac85]
    type = ACGrGrPoly
    variable = eta85
  []
  [time86]
    type = TimeDerivative
    variable = eta86
  []
  [ac86]
    type = ACGrGrPoly
    variable = eta86
  []
  [time87]
    type = TimeDerivative
    variable = eta87
  []
  [ac87]
    type = ACGrGrPoly
    variable = eta87
  []
  [time88]
    type = TimeDerivative
    variable = eta88
  []
  [ac88]
    type = ACGrGrPoly
    variable = eta88
  []
  [time89]
    type = TimeDerivative
    variable = eta89
  []
  [ac89]
    type = ACGrGrPoly
    variable = eta89
  []
  [time90]
    type = TimeDerivative
    variable = eta90
  []
  [ac90]
    type = ACGrGrPoly
    variable = eta90
  []
  [time91]
    type = TimeDerivative
    variable = eta91
  []
  [ac91]
    type = ACGrGrPoly
    variable = eta91
  []
  [time92]
    type = TimeDerivative
    variable = eta92
  []
  [ac92]
    type = ACGrGrPoly
    variable = eta92
  []
  [time93]
    type = TimeDerivative
    variable = eta93
  []
  [ac93]
    type = ACGrGrPoly
    variable = eta93
  []
  [time94]
    type = TimeDerivative
    variable = eta94
  []
  [ac94]
    type = ACGrGrPoly
    variable = eta94
  []
  [time95]
    type = TimeDerivative
    variable = eta95
  []
  [ac95]
    type = ACGrGrPoly
    variable = eta95
  []
  [time96]
    type = TimeDerivative
    variable = eta96
  []
  [ac96]
    type = ACGrGrPoly
    variable = eta96
  []
  [time97]
    type = TimeDerivative
    variable = eta97
  []
  [ac97]
    type = ACGrGrPoly
    variable = eta97
  []
  [time98]
    type = TimeDerivative
    variable = eta98
  []
  [ac98]
    type = ACGrGrPoly
    variable = eta98
  []
  [time99]
    type = TimeDerivative
    variable = eta99
  []
  [ac99]
    type = ACGrGrPoly
    variable = eta99
  []
[]

[AuxVariables]
  [bnds]
    order = FIRST
    family = LAGRANGE
  []
[]

[AuxKernels]
  [bnds]
    type = BndsCalcAux
    variable = bnds
    v = 'eta0 eta1 eta2 eta3 eta4 eta5 eta6 eta7 eta8 eta9 eta10 eta11 eta12 eta13 eta14 eta15 eta16 eta17 eta18 eta19 eta20 eta21 eta22 eta23 eta24 eta25 eta26 eta27 eta28 eta29 eta30 eta31 eta32 eta33 eta34 eta35 eta36 eta37 eta38 eta39 eta40 eta41 eta42 eta43 eta44 eta45 eta46 eta47 eta48 eta49 eta50 eta51 eta52 eta53 eta54 eta55 eta56 eta57 eta58 eta59 eta60 eta61 eta62 eta63 eta64 eta65 eta66 eta67 eta68 eta69 eta70 eta71 eta72 eta73 eta74 eta75 eta76 eta77 eta78 eta79 eta80 eta81 eta82 eta83 eta84 eta85 eta86 eta87 eta88 eta89 eta90 eta91 eta92 eta93 eta94 eta95 eta96 eta97 eta98 eta99'
    execute_on = timestep_end
  []
[]

[Executioner]
  type = Transient
  solve_type = NEWTON
  scheme = bdf2
  dt = 1e-4
  end_time = 1.0

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 1e-4
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
    timestep_limiting_function = '1'
  []
[]

[Preconditioning]
  [smp]
    type = SMP
    full = true
  []
[]

[Outputs]
  exodus = true
  csv = true
[]