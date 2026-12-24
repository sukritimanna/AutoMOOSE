[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 64
  ny = 64
  xmin = 0.0
  xmax = 1.0
  ymin = 0.0
  ymax = 1.0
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

[UserObjects]
  [./voronoi]
    type = PolycrystalVoronoi
    op_num = 20
    rand_seed = 12345
    columnar_3D = false
  [../]
  [./grain_growth]
    type = GBEvolution
    T = 475
  [../]
[]

[Functions]
[]

[Kernels]
  [./time]
    type = ACGrGrPoly
    variable = gr0
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int0]
    type = ACInterface
    variable = gr0
    mob_name = L
    kappa_name = kappa
  [../]

  [./time1]
    type = ACGrGrPoly
    variable = gr1
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int1]
    type = ACInterface
    variable = gr1
    mob_name = L
    kappa_name = kappa
  [../]

  [./time2]
    type = ACGrGrPoly
    variable = gr2
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int2]
    type = ACInterface
    variable = gr2
    mob_name = L
    kappa_name = kappa
  [../]

  [./time3]
    type = ACGrGrPoly
    variable = gr3
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int3]
    type = ACInterface
    variable = gr3
    mob_name = L
    kappa_name = kappa
  [../]

  [./time4]
    type = ACGrGrPoly
    variable = gr4
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int4]
    type = ACInterface
    variable = gr4
    mob_name = L
    kappa_name = kappa
  [../]

  [./time5]
    type = ACGrGrPoly
    variable = gr5
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int5]
    type = ACInterface
    variable = gr5
    mob_name = L
    kappa_name = kappa
  [../]

  [./time6]
    type = ACGrGrPoly
    variable = gr6
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int6]
    type = ACInterface
    variable = gr6
    mob_name = L
    kappa_name = kappa
  [../]

  [./time7]
    type = ACGrGrPoly
    variable = gr7
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int7]
    type = ACInterface
    variable = gr7
    mob_name = L
    kappa_name = kappa
  [../]

  [./time8]
    type = ACGrGrPoly
    variable = gr8
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int8]
    type = ACInterface
    variable = gr8
    mob_name = L
    kappa_name = kappa
  [../]

  [./time9]
    type = ACGrGrPoly
    variable = gr9
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int9]
    type = ACInterface
    variable = gr9
    mob_name = L
    kappa_name = kappa
  [../]

  [./time10]
    type = ACGrGrPoly
    variable = gr10
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int10]
    type = ACInterface
    variable = gr10
    mob_name = L
    kappa_name = kappa
  [../]

  [./time11]
    type = ACGrGrPoly
    variable = gr11
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int11]
    type = ACInterface
    variable = gr11
    mob_name = L
    kappa_name = kappa
  [../]

  [./time12]
    type = ACGrGrPoly
    variable = gr12
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int12]
    type = ACInterface
    variable = gr12
    mob_name = L
    kappa_name = kappa
  [../]

  [./time13]
    type = ACGrGrPoly
    variable = gr13
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int13]
    type = ACInterface
    variable = gr13
    mob_name = L
    kappa_name = kappa
  [../]

  [./time14]
    type = ACGrGrPoly
    variable = gr14
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int14]
    type = ACInterface
    variable = gr14
    mob_name = L
    kappa_name = kappa
  [../]

  [./time15]
    type = ACGrGrPoly
    variable = gr15
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int15]
    type = ACInterface
    variable = gr15
    mob_name = L
    kappa_name = kappa
  [../]

  [./time16]
    type = ACGrGrPoly
    variable = gr16
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int16]
    type = ACInterface
    variable = gr16
    mob_name = L
    kappa_name = kappa
  [../]

  [./time17]
    type = ACGrGrPoly
    variable = gr17
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int17]
    type = ACInterface
    variable = gr17
    mob_name = L
    kappa_name = kappa
  [../]

  [./time18]
    type = ACGrGrPoly
    variable = gr18
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int18]
    type = ACInterface
    variable = gr18
    mob_name = L
    kappa_name = kappa
  [../]

  [./time19]
    type = ACGrGrPoly
    variable = gr19
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    mob_name = L
    f_name = F
  [../]
  [./int19]
    type = ACInterface
    variable = gr19
    mob_name = L
    kappa_name = kappa
  [../]
[]

[Materials]
  [./constants]
    type = GenericConstantMaterial
    prop_names = 'L kappa'
    prop_values = '1.0 1.0'
  [../]
  [./free_energy]
    type = DerivativeParsedMaterial
    property_name = F
    coupled_variables = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
    expression = 'gr0^4/4 - gr0^2/2 + gr1^4/4 - gr1^2/2 + gr2^4/4 - gr2^2/2 + gr3^4/4 - gr3^2/2 + gr4^4/4 - gr4^2/2 + gr5^4/4 - gr5^2/2 + gr6^4/4 - gr6^2/2 + gr7^4/4 - gr7^2/2 + gr8^4/4 - gr8^2/2 + gr9^4/4 - gr9^2/2 + gr10^4/4 - gr10^2/2 + gr11^4/4 - gr11^2/2 + gr12^4/4 - gr12^2/2 + gr13^4/4 - gr13^2/2 + gr14^4/4 - gr14^2/2 + gr15^4/4 - gr15^2/2 + gr16^4/4 - gr16^2/2 + gr17^4/4 - gr17^2/2 + gr18^4/4 - gr18^2/2 + gr19^4/4 - gr19^2/2 + 2*(gr0^2*gr1^2 + gr0^2*gr2^2 + gr0^2*gr3^2 + gr0^2*gr4^2 + gr0^2*gr5^2 + gr0^2*gr6^2 + gr0^2*gr7^2 + gr0^2*gr8^2 + gr0^2*gr9^2 + gr0^2*gr10^2 + gr0^2*gr11^2 + gr0^2*gr12^2 + gr0^2*gr13^2 + gr0^2*gr14^2 + gr0^2*gr15^2 + gr0^2*gr16^2 + gr0^2*gr17^2 + gr0^2*gr18^2 + gr0^2*gr19^2 + gr1^2*gr2^2 + gr1^2*gr3^2 + gr1^2*gr4^2 + gr1^2*gr5^2 + gr1^2*gr6^2 + gr1^2*gr7^2 + gr1^2*gr8^2 + gr1^2*gr9^2 + gr1^2*gr10^2 + gr1^2*gr11^2 + gr1^2*gr12^2 + gr1^2*gr13^2 + gr1^2*gr14^2 + gr1^2*gr15^2 + gr1^2*gr16^2 + gr1^2*gr17^2 + gr1^2*gr18^2 + gr1^2*gr19^2 + gr2^2*gr3^2 + gr2^2*gr4^2 + gr2^2*gr5^2 + gr2^2*gr6^2 + gr2^2*gr7^2 + gr2^2*gr8^2 + gr2^2*gr9^2 + gr2^2*gr10^2 + gr2^2*gr11^2 + gr2^2*gr12^2 + gr2^2*gr13^2 + gr2^2*gr14^2 + gr2^2*gr15^2 + gr2^2*gr16^2 + gr2^2*gr17^2 + gr2^2*gr18^2 + gr2^2*gr19^2 + gr3^2*gr4^2 + gr3^2*gr5^2 + gr3^2*gr6^2 + gr3^2*gr7^2 + gr3^2*gr8^2 + gr3^2*gr9^2 + gr3^2*gr10^2 + gr3^2*gr11^2 + gr3^2*gr12^2 + gr3^2*gr13^2 + gr3^2*gr14^2 + gr3^2*gr15^2 + gr3^2*gr16^2 + gr3^2*gr17^2 + gr3^2*gr18^2 + gr3^2*gr19^2 + gr4^2*gr5^2 + gr4^2*gr6^2 + gr4^2*gr7^2 + gr4^2*gr8^2 + gr4^2*gr9^2 + gr4^2*gr10^2 + gr4^2*gr11^2 + gr4^2*gr12^2 + gr4^2*gr13^2 + gr4^2*gr14^2 + gr4^2*gr15^2 + gr4^2*gr16^2 + gr4^2*gr17^2 + gr4^2*gr18^2 + gr4^2*gr19^2 + gr5^2*gr6^2 + gr5^2*gr7^2 + gr5^2*gr8^2 + gr5^2*gr9^2 + gr5^2*gr10^2 + gr5^2*gr11^2 + gr5^2*gr12^2 + gr5^2*gr13^2 + gr5^2*gr14^2 + gr5^2*gr15^2 + gr5^2*gr16^2 + gr5^2*gr17^2 + gr5^2*gr18^2 + gr5^2*gr19^2 + gr6^2*gr7^2 + gr6^2*gr8^2 + gr6^2*gr9^2 + gr6^2*gr10^2 + gr6^2*gr11^2 + gr6^2*gr12^2 + gr6^2*gr13^2 + gr6^2*gr14^2 + gr6^2*gr15^2 + gr6^2*gr16^2 + gr6^2*gr17^2 + gr6^2*gr18^2 + gr6^2*gr19^2 + gr7^2*gr8^2 + gr7^2*gr9^2 + gr7^2*gr10^2 + gr7^2*gr11^2 + gr7^2*gr12^2 + gr7^2*gr13^2 + gr7^2*gr14^2 + gr7^2*gr15^2 + gr7^2*gr16^2 + gr7^2*gr17^2 + gr7^2*gr18^2 + gr7^2*gr19^2 + gr8^2*gr9^2 + gr8^2*gr10^2 + gr8^2*gr11^2 + gr8^2*gr12^2 + gr8^2*gr13^2 + gr8^2*gr14^2 + gr8^2*gr15^2 + gr8^2*gr16^2 + gr8^2*gr17^2 + gr8^2*gr18^2 + gr8^2*gr19^2 + gr9^2*gr10^2 + gr9^2*gr11^2 + gr9^2*gr12^2 + gr9^2*gr13^2 + gr9^2*gr14^2 + gr9^2*gr15^2 + gr9^2*gr16^2 + gr9^2*gr17^2 + gr9^2*gr18^2 + gr9^2*gr19^2 + gr10^2*gr11^2 + gr10^2*gr12^2 + gr10^2*gr13^2 + gr10^2*gr14^2 + gr10^2*gr15^2 + gr10^2*gr16^2 + gr10^2*gr17^2 + gr10^2*gr18^2 + gr10^2*gr19^2 + gr11^2*gr12^2 + gr11^2*gr13^2 + gr11^2*gr14^2 + gr11^2*gr15^2 + gr11^2*gr16^2 + gr11^2*gr17^2 + gr11^2*gr18^2 + gr11^2*gr19^2 + gr12^2*gr13^2 + gr12^2*gr14^2 + gr12^2*gr15^2 + gr12^2*gr16^2 + gr12^2*gr17^2 + gr12^2*gr18^2 + gr12^2*gr19^2 + gr13^2*gr14^2 + gr13^2*gr15^2 + gr13^2*gr16^2 + gr13^2*gr17^2 + gr13^2*gr18^2 + gr13^2*gr19^2 + gr14^2*gr15^2 + gr14^2*gr16^2 + gr14^2*gr17^2 + gr14^2*gr18^2 + gr14^2*gr19^2 + gr15^2*gr16^2 + gr15^2*gr17^2 + gr15^2*gr18^2 + gr15^2*gr19^2 + gr16^2*gr17^2 + gr16^2*gr18^2 + gr16^2*gr19^2 + gr17^2*gr18^2 + gr17^2*gr19^2 + gr18^2*gr19^2)'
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
  solve_type = NEWTON
  scheme = bdf2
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

[Outputs]
  exodus = true
  csv = true
[]