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
    grain_num = 50
    columnar_3D = false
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
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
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
  [./grain_data]
    type = GrainGrowthMaterial
    op_num = 50
    var_name_base = gr
    T = 500
    model = GBEvolution
  [../]
[]

[Functions]
[]

[Materials]
  [./gb]
    type = GenericConstantMaterial
    prop_names = 'T'
    prop_values = '500'
  [../]
[]

[Kernels]
  [./time_gr0]
    type = TimeDerivative
    variable = gr0
  [../]
  [./eta_gr0]
    type = ACGrGrPoly
    variable = gr0
    v = 'gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr1]
    type = TimeDerivative
    variable = gr1
  [../]
  [./eta_gr1]
    type = ACGrGrPoly
    variable = gr1
    v = 'gr0 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr2]
    type = TimeDerivative
    variable = gr2
  [../]
  [./eta_gr2]
    type = ACGrGrPoly
    variable = gr2
    v = 'gr0 gr1 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr3]
    type = TimeDerivative
    variable = gr3
  [../]
  [./eta_gr3]
    type = ACGrGrPoly
    variable = gr3
    v = 'gr0 gr1 gr2 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr4]
    type = TimeDerivative
    variable = gr4
  [../]
  [./eta_gr4]
    type = ACGrGrPoly
    variable = gr4
    v = 'gr0 gr1 gr2 gr3 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr5]
    type = TimeDerivative
    variable = gr5
  [../]
  [./eta_gr5]
    type = ACGrGrPoly
    variable = gr5
    v = 'gr0 gr1 gr2 gr3 gr4 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr6]
    type = TimeDerivative
    variable = gr6
  [../]
  [./eta_gr6]
    type = ACGrGrPoly
    variable = gr6
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr7]
    type = TimeDerivative
    variable = gr7
  [../]
  [./eta_gr7]
    type = ACGrGrPoly
    variable = gr7
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr8]
    type = TimeDerivative
    variable = gr8
  [../]
  [./eta_gr8]
    type = ACGrGrPoly
    variable = gr8
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr9]
    type = TimeDerivative
    variable = gr9
  [../]
  [./eta_gr9]
    type = ACGrGrPoly
    variable = gr9
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr10]
    type = TimeDerivative
    variable = gr10
  [../]
  [./eta_gr10]
    type = ACGrGrPoly
    variable = gr10
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr11]
    type = TimeDerivative
    variable = gr11
  [../]
  [./eta_gr11]
    type = ACGrGrPoly
    variable = gr11
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr12]
    type = TimeDerivative
    variable = gr12
  [../]
  [./eta_gr12]
    type = ACGrGrPoly
    variable = gr12
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr13]
    type = TimeDerivative
    variable = gr13
  [../]
  [./eta_gr13]
    type = ACGrGrPoly
    variable = gr13
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr14]
    type = TimeDerivative
    variable = gr14
  [../]
  [./eta_gr14]
    type = ACGrGrPoly
    variable = gr14
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr15]
    type = TimeDerivative
    variable = gr15
  [../]
  [./eta_gr15]
    type = ACGrGrPoly
    variable = gr15
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr16]
    type = TimeDerivative
    variable = gr16
  [../]
  [./eta_gr16]
    type = ACGrGrPoly
    variable = gr16
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr17]
    type = TimeDerivative
    variable = gr17
  [../]
  [./eta_gr17]
    type = ACGrGrPoly
    variable = gr17
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr18]
    type = TimeDerivative
    variable = gr18
  [../]
  [./eta_gr18]
    type = ACGrGrPoly
    variable = gr18
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr19]
    type = TimeDerivative
    variable = gr19
  [../]
  [./eta_gr19]
    type = ACGrGrPoly
    variable = gr19
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr20]
    type = TimeDerivative
    variable = gr20
  [../]
  [./eta_gr20]
    type = ACGrGrPoly
    variable = gr20
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr21]
    type = TimeDerivative
    variable = gr21
  [../]
  [./eta_gr21]
    type = ACGrGrPoly
    variable = gr21
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr22]
    type = TimeDerivative
    variable = gr22
  [../]
  [./eta_gr22]
    type = ACGrGrPoly
    variable = gr22
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr23]
    type = TimeDerivative
    variable = gr23
  [../]
  [./eta_gr23]
    type = ACGrGrPoly
    variable = gr23
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr24]
    type = TimeDerivative
    variable = gr24
  [../]
  [./eta_gr24]
    type = ACGrGrPoly
    variable = gr24
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr25]
    type = TimeDerivative
    variable = gr25
  [../]
  [./eta_gr25]
    type = ACGrGrPoly
    variable = gr25
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr26]
    type = TimeDerivative
    variable = gr26
  [../]
  [./eta_gr26]
    type = ACGrGrPoly
    variable = gr26
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr27]
    type = TimeDerivative
    variable = gr27
  [../]
  [./eta_gr27]
    type = ACGrGrPoly
    variable = gr27
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr28]
    type = TimeDerivative
    variable = gr28
  [../]
  [./eta_gr28]
    type = ACGrGrPoly
    variable = gr28
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr29]
    type = TimeDerivative
    variable = gr29
  [../]
  [./eta_gr29]
    type = ACGrGrPoly
    variable = gr29
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr30]
    type = TimeDerivative
    variable = gr30
  [../]
  [./eta_gr30]
    type = ACGrGrPoly
    variable = gr30
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr31]
    type = TimeDerivative
    variable = gr31
  [../]
  [./eta_gr31]
    type = ACGrGrPoly
    variable = gr31
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr32]
    type = TimeDerivative
    variable = gr32
  [../]
  [./eta_gr32]
    type = ACGrGrPoly
    variable = gr32
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr33]
    type = TimeDerivative
    variable = gr33
  [../]
  [./eta_gr33]
    type = ACGrGrPoly
    variable = gr33
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr34]
    type = TimeDerivative
    variable = gr34
  [../]
  [./eta_gr34]
    type = ACGrGrPoly
    variable = gr34
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr35]
    type = TimeDerivative
    variable = gr35
  [../]
  [./eta_gr35]
    type = ACGrGrPoly
    variable = gr35
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr36]
    type = TimeDerivative
    variable = gr36
  [../]
  [./eta_gr36]
    type = ACGrGrPoly
    variable = gr36
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr37]
    type = TimeDerivative
    variable = gr37
  [../]
  [./eta_gr37]
    type = ACGrGrPoly
    variable = gr37
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr38]
    type = TimeDerivative
    variable = gr38
  [../]
  [./eta_gr38]
    type = ACGrGrPoly
    variable = gr38
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr39]
    type = TimeDerivative
    variable = gr39
  [../]
  [./eta_gr39]
    type = ACGrGrPoly
    variable = gr39
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr40]
    type = TimeDerivative
    variable = gr40
  [../]
  [./eta_gr40]
    type = ACGrGrPoly
    variable = gr40
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr41]
    type = TimeDerivative
    variable = gr41
  [../]
  [./eta_gr41]
    type = ACGrGrPoly
    variable = gr41
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr42]
    type = TimeDerivative
    variable = gr42
  [../]
  [./eta_gr42]
    type = ACGrGrPoly
    variable = gr42
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr43]
    type = TimeDerivative
    variable = gr43
  [../]
  [./eta_gr43]
    type = ACGrGrPoly
    variable = gr43
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr44 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr44]
    type = TimeDerivative
    variable = gr44
  [../]
  [./eta_gr44]
    type = ACGrGrPoly
    variable = gr44
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr45 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr45]
    type = TimeDerivative
    variable = gr45
  [../]
  [./eta_gr45]
    type = ACGrGrPoly
    variable = gr45
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr46 gr47 gr48 gr49'
  [../]

  [./time_gr46]
    type = TimeDerivative
    variable = gr46
  [../]
  [./eta_gr46]
    type = ACGrGrPoly
    variable = gr46
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr47 gr48 gr49'
  [../]

  [./time_gr47]
    type = TimeDerivative
    variable = gr47
  [../]
  [./eta_gr47]
    type = ACGrGrPoly
    variable = gr47
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr48 gr49'
  [../]

  [./time_gr48]
    type = TimeDerivative
    variable = gr48
  [../]
  [./eta_gr48]
    type = ACGrGrPoly
    variable = gr48
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr49'
  [../]

  [./time_gr49]
    type = TimeDerivative
    variable = gr49
  [../]
  [./eta_gr49]
    type = ACGrGrPoly
    variable = gr49
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48'
  [../]
[]

[BCs]
  [./Periodic]
    [./x]
      auto_direction = 'x'
    [../]
    [./y]
      auto_direction = 'y'
    [../]
  [../]
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON

  dt = 1e-3
  end_time = 10.0

  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  l_tol = 1e-6
  l_max_its = 50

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

[Outputs]
  exodus = true
  csv = true
[]