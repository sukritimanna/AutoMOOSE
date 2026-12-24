[Mesh]
  [./gen]
    type = GeneratedMeshGenerator
    dim = 2
    nx = 128
    ny = 128
    xmin = 0.0
    xmax = 1.0
    ymin = 0.0
    ymax = 1.0
  [../]
  [./mesh]
    type = GeneratedMesh
    dim = 2
    nx = 128
    ny = 128
    xmin = 0.0
    xmax = 1.0
    ymin = 0.0
    ymax = 1.0
  [../]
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
  [./PolyIC]
    type = PolycrystalVoronoi
    variable = gr0
    op_num = 50
    grain_num = 50
    rand_seed = 12345
    columnar_3D = false
  [../]
[]

[AuxVariables]
  [./bnds]
    order = CONSTANT
    family = MONOMIAL
  [../]
[]

[Functions]
[]

[UserObjects]
  [./voronoi]
    type = PolycrystalVoronoi
    op_num = 50
    grain_num = 50
    rand_seed = 12345
    columnar_3D = false
  [../]
[]

[Materials]
  [./gb]
    type = GBEvolution
    T = 525
    wGB = 1.0
    M_GB = 1.0
    gamma_GB = 1.0
    kappa_GB = 1.0
    L = 1.0
  [../]
[]

[Kernels]
  [./time]
    type = TimeDerivative
    variable = gr0
  [../]
  [./acgrain]
    type = ACGrGrPoly
    variable = gr0
  [../]
[]

[BCs]
  [./Periodic]
    [./x]
      auto_direction = x
    [../]
    [./y]
      auto_direction = y
    [../]
  [../]
[]

[AuxKernels]
  [./bnds]
    type = BndsCalcAux
    variable = bnds
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
    execute_on = timestep_end
  [../]
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON
  dt = 1e-3
  end_time = 1.0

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
[]

[Outputs]
  exodus = true
  csv = true
[]