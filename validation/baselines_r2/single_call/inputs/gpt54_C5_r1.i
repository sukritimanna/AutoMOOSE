# 2D polycrystalline grain growth using the phase_field module
# GBEvolution material model with PolycrystalVoronoi initial condition
# Periodic square domain, 50 grains, T = 550 K, adaptive time stepping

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
    type = PolycrystalVoronoiIC
    variable = gr0
    op_num = 50
    rand_seed = 12345
    grain_num = 50
    columnar_3D = false
    x_variation = 1.0
    y_variation = 1.0
    z_variation = 0.0
    int_width = 0.02
  []
[]

[BCs]
  [Periodic]
    [all]
      auto_direction = 'x y'
    []
  []
[]

[Kernels]
  [time]
    type = TimeDerivative
    variable = gr0
  []
  [eta0_bulk]
    type = ACGrGrPoly
    variable = gr0
    v = 'gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta0_int]
    type = ACInterface
    variable = gr0
  []

  [time1]
    type = TimeDerivative
    variable = gr1
  []
  [eta1_bulk]
    type = ACGrGrPoly
    variable = gr1
    v = 'gr0 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta1_int]
    type = ACInterface
    variable = gr1
  []

  [time2]
    type = TimeDerivative
    variable = gr2
  []
  [eta2_bulk]
    type = ACGrGrPoly
    variable = gr2
    v = 'gr0 gr1 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta2_int]
    type = ACInterface
    variable = gr2
  []

  [time3]
    type = TimeDerivative
    variable = gr3
  []
  [eta3_bulk]
    type = ACGrGrPoly
    variable = gr3
    v = 'gr0 gr1 gr2 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta3_int]
    type = ACInterface
    variable = gr3
  []

  [time4]
    type = TimeDerivative
    variable = gr4
  []
  [eta4_bulk]
    type = ACGrGrPoly
    variable = gr4
    v = 'gr0 gr1 gr2 gr3 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta4_int]
    type = ACInterface
    variable = gr4
  []

  [time5]
    type = TimeDerivative
    variable = gr5
  []
  [eta5_bulk]
    type = ACGrGrPoly
    variable = gr5
    v = 'gr0 gr1 gr2 gr3 gr4 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta5_int]
    type = ACInterface
    variable = gr5
  []

  [time6]
    type = TimeDerivative
    variable = gr6
  []
  [eta6_bulk]
    type = ACGrGrPoly
    variable = gr6
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta6_int]
    type = ACInterface
    variable = gr6
  []

  [time7]
    type = TimeDerivative
    variable = gr7
  []
  [eta7_bulk]
    type = ACGrGrPoly
    variable = gr7
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta7_int]
    type = ACInterface
    variable = gr7
  []

  [time8]
    type = TimeDerivative
    variable = gr8
  []
  [eta8_bulk]
    type = ACGrGrPoly
    variable = gr8
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta8_int]
    type = ACInterface
    variable = gr8
  []

  [time9]
    type = TimeDerivative
    variable = gr9
  []
  [eta9_bulk]
    type = ACGrGrPoly
    variable = gr9
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta9_int]
    type = ACInterface
    variable = gr9
  []

  [time10]
    type = TimeDerivative
    variable = gr10
  []
  [eta10_bulk]
    type = ACGrGrPoly
    variable = gr10
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta10_int]
    type = ACInterface
    variable = gr10
  []

  [time11]
    type = TimeDerivative
    variable = gr11
  []
  [eta11_bulk]
    type = ACGrGrPoly
    variable = gr11
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta11_int]
    type = ACInterface
    variable = gr11
  []

  [time12]
    type = TimeDerivative
    variable = gr12
  []
  [eta12_bulk]
    type = ACGrGrPoly
    variable = gr12
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta12_int]
    type = ACInterface
    variable = gr12
  []

  [time13]
    type = TimeDerivative
    variable = gr13
  []
  [eta13_bulk]
    type = ACGrGrPoly
    variable = gr13
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta13_int]
    type = ACInterface
    variable = gr13
  []

  [time14]
    type = TimeDerivative
    variable = gr14
  []
  [eta14_bulk]
    type = ACGrGrPoly
    variable = gr14
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta14_int]
    type = ACInterface
    variable = gr14
  []

  [time15]
    type = TimeDerivative
    variable = gr15
  []
  [eta15_bulk]
    type = ACGrGrPoly
    variable = gr15
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta15_int]
    type = ACInterface
    variable = gr15
  []

  [time16]
    type = TimeDerivative
    variable = gr16
  []
  [eta16_bulk]
    type = ACGrGrPoly
    variable = gr16
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta16_int]
    type = ACInterface
    variable = gr16
  []

  [time17]
    type = TimeDerivative
    variable = gr17
  []
  [eta17_bulk]
    type = ACGrGrPoly
    variable = gr17
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta17_int]
    type = ACInterface
    variable = gr17
  []

  [time18]
    type = TimeDerivative
    variable = gr18
  []
  [eta18_bulk]
    type = ACGrGrPoly
    variable = gr18
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta18_int]
    type = ACInterface
    variable = gr18
  []

  [time19]
    type = TimeDerivative
    variable = gr19
  []
  [eta19_bulk]
    type = ACGrGrPoly
    variable = gr19
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta19_int]
    type = ACInterface
    variable = gr19
  []

  [time20]
    type = TimeDerivative
    variable = gr20
  []
  [eta20_bulk]
    type = ACGrGrPoly
    variable = gr20
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta20_int]
    type = ACInterface
    variable = gr20
  []

  [time21]
    type = TimeDerivative
    variable = gr21
  []
  [eta21_bulk]
    type = ACGrGrPoly
    variable = gr21
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta21_int]
    type = ACInterface
    variable = gr21
  []

  [time22]
    type = TimeDerivative
    variable = gr22
  []
  [eta22_bulk]
    type = ACGrGrPoly
    variable = gr22
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta22_int]
    type = ACInterface
    variable = gr22
  []

  [time23]
    type = TimeDerivative
    variable = gr23
  []
  [eta23_bulk]
    type = ACGrGrPoly
    variable = gr23
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta23_int]
    type = ACInterface
    variable = gr23
  []

  [time24]
    type = TimeDerivative
    variable = gr24
  []
  [eta24_bulk]
    type = ACGrGrPoly
    variable = gr24
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta24_int]
    type = ACInterface
    variable = gr24
  []

  [time25]
    type = TimeDerivative
    variable = gr25
  []
  [eta25_bulk]
    type = ACGrGrPoly
    variable = gr25
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta25_int]
    type = ACInterface
    variable = gr25
  []

  [time26]
    type = TimeDerivative
    variable = gr26
  []
  [eta26_bulk]
    type = ACGrGrPoly
    variable = gr26
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta26_int]
    type = ACInterface
    variable = gr26
  []

  [time27]
    type = TimeDerivative
    variable = gr27
  []
  [eta27_bulk]
    type = ACGrGrPoly
    variable = gr27
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta27_int]
    type = ACInterface
    variable = gr27
  []

  [time28]
    type = TimeDerivative
    variable = gr28
  []
  [eta28_bulk]
    type = ACGrGrPoly
    variable = gr28
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta28_int]
    type = ACInterface
    variable = gr28
  []

  [time29]
    type = TimeDerivative
    variable = gr29
  []
  [eta29_bulk]
    type = ACGrGrPoly
    variable = gr29
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta29_int]
    type = ACInterface
    variable = gr29
  []

  [time30]
    type = TimeDerivative
    variable = gr30
  []
  [eta30_bulk]
    type = ACGrGrPoly
    variable = gr30
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta30_int]
    type = ACInterface
    variable = gr30
  []

  [time31]
    type = TimeDerivative
    variable = gr31
  []
  [eta31_bulk]
    type = ACGrGrPoly
    variable = gr31
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta31_int]
    type = ACInterface
    variable = gr31
  []

  [time32]
    type = TimeDerivative
    variable = gr32
  []
  [eta32_bulk]
    type = ACGrGrPoly
    variable = gr32
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta32_int]
    type = ACInterface
    variable = gr32
  []

  [time33]
    type = TimeDerivative
    variable = gr33
  []
  [eta33_bulk]
    type = ACGrGrPoly
    variable = gr33
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta33_int]
    type = ACInterface
    variable = gr33
  []

  [time34]
    type = TimeDerivative
    variable = gr34
  []
  [eta34_bulk]
    type = ACGrGrPoly
    variable = gr34
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta34_int]
    type = ACInterface
    variable = gr34
  []

  [time35]
    type = TimeDerivative
    variable = gr35
  []
  [eta35_bulk]
    type = ACGrGrPoly
    variable = gr35
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta35_int]
    type = ACInterface
    variable = gr35
  []

  [time36]
    type = TimeDerivative
    variable = gr36
  []
  [eta36_bulk]
    type = ACGrGrPoly
    variable = gr36
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta36_int]
    type = ACInterface
    variable = gr36
  []

  [time37]
    type = TimeDerivative
    variable = gr37
  []
  [eta37_bulk]
    type = ACGrGrPoly
    variable = gr37
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta37_int]
    type = ACInterface
    variable = gr37
  []

  [time38]
    type = TimeDerivative
    variable = gr38
  []
  [eta38_bulk]
    type = ACGrGrPoly
    variable = gr38
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta38_int]
    type = ACInterface
    variable = gr38
  []

  [time39]
    type = TimeDerivative
    variable = gr39
  []
  [eta39_bulk]
    type = ACGrGrPoly
    variable = gr39
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta39_int]
    type = ACInterface
    variable = gr39
  []

  [time40]
    type = TimeDerivative
    variable = gr40
  []
  [eta40_bulk]
    type = ACGrGrPoly
    variable = gr40
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta40_int]
    type = ACInterface
    variable = gr40
  []

  [time41]
    type = TimeDerivative
    variable = gr41
  []
  [eta41_bulk]
    type = ACGrGrPoly
    variable = gr41
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta41_int]
    type = ACInterface
    variable = gr41
  []

  [time42]
    type = TimeDerivative
    variable = gr42
  []
  [eta42_bulk]
    type = ACGrGrPoly
    variable = gr42
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta42_int]
    type = ACInterface
    variable = gr42
  []

  [time43]
    type = TimeDerivative
    variable = gr43
  []
  [eta43_bulk]
    type = ACGrGrPoly
    variable = gr43
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr44 gr45 gr46 gr47 gr48 gr49'
  []
  [eta43_int]
    type = ACInterface
    variable = gr43
  []

  [time44]
    type = TimeDerivative
    variable = gr44
  []
  [eta44_bulk]
    type = ACGrGrPoly
    variable = gr44
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr45 gr46 gr47 gr48 gr49'
  []
  [eta44_int]
    type = ACInterface
    variable = gr44
  []

  [time45]
    type = TimeDerivative
    variable = gr45
  []
  [eta45_bulk]
    type = ACGrGrPoly
    variable = gr45
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr46 gr47 gr48 gr49'
  []
  [eta45_int]
    type = ACInterface
    variable = gr45
  []

  [time46]
    type = TimeDerivative
    variable = gr46
  []
  [eta46_bulk]
    type = ACGrGrPoly
    variable = gr46
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr47 gr48 gr49'
  []
  [eta46_int]
    type = ACInterface
    variable = gr46
  []

  [time47]
    type = TimeDerivative
    variable = gr47
  []
  [eta47_bulk]
    type = ACGrGrPoly
    variable = gr47
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr48 gr49'
  []
  [eta47_int]
    type = ACInterface
    variable = gr47
  []

  [time48]
    type = TimeDerivative
    variable = gr48
  []
  [eta48_bulk]
    type = ACGrGrPoly
    variable = gr48
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr49'
  []
  [eta48_int]
    type = ACInterface
    variable = gr48
  []

  [time49]
    type = TimeDerivative
    variable = gr49
  []
  [eta49_bulk]
    type = ACGrGrPoly
    variable = gr49
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48'
  []
  [eta49_int]
    type = ACInterface
    variable = gr49
  []
[]

[Materials]
  [gb]
    type = GBEvolution
    T = 550
    wGB = 0.02
    length_scale = 1.0
    time_scale = 1.0
  []
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON

  start_time = 0.0
  end_time = 50.0
  dt = 1.0e-3
  dtmin = 1.0e-6
  dtmax = 1.0

  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10
  l_tol = 1.0e-6
  l_max_its = 200
  nl_max_its = 30

  [TimeStepper]
    type = IterationAdaptiveDT
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
    linear_iteration_ratio = 100
  []
[]

[Outputs]
  exodus = true
  csv = true
  checkpoint = true
[]