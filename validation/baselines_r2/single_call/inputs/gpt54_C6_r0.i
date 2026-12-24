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
  op_num = 100
  var_name_base = gr
[]

[Variables]
  [./PolycrystalVariables]
  [../]
[]

[ICs]
  [./PolycrystalICs]
    op_num = 100
    var_name_base = gr
  [../]
[]

[UserObjects]
  [./voronoi]
    type = PolycrystalVoronoi
    grain_num = 100
    rand_seed = 12345
    columnar_3D = false
  [../]
[]

[Functions]
  [./T]
    type = ParsedFunction
    expression = 500.0
  [../]
[]

[AuxVariables]
  [./bnds]
    order = FIRST
    family = LAGRANGE
  [../]
[]

[AuxKernels]
  [./bnds]
    type = BndsCalcAux
    variable = bnds
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
  [../]
[]

[Kernels]
  [./Time]
    type = TimeDerivative
    variable = gr0
  [../]
[]

[BCs]
  [./Periodic]
    [./left_right]
      primary = 'left'
      secondary = 'right'
      translation = '1 0 0'
    [../]
    [./bottom_top]
      primary = 'bottom'
      secondary = 'top'
      translation = '0 1 0'
    [../]
  [../]
[]

[Materials]
  [./gb]
    type = GBEvolution
    T = T
    wGB = 1.0
    length_scale = 1.0
    time_scale = 1.0
    GBmob0 = 1.0
    Q = 0.0
  [../]
[]

[Actions]
  [./polycrystal_kernel]
    type = PolycrystalKernelAction
    variable_base = gr
    op_num = 100
    implicit = true
  [../]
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
  end_time = 50.0
  dt = 1e-3
  dtmin = 1e-6
  dtmax = 0.1
  [./TimeStepper]
    type = IterationAdaptiveDT
    optimal_iterations = 8
    growth_factor = 1.2
    cutback_factor = 0.5
    linear_iteration_ratio = 100
  [../]
[]

[Outputs]
  exodus = true
  csv = true
[]