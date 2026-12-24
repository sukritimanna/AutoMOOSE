[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 40
  ny = 40
  xmin = 0
  xmax = 100
  ymin = 0
  ymax = 100
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 50
  var_name_base = gr
[]

[Variables]
  [PolycrystalVariables]
    op_num = 50
    var_name_base = gr
    order = FIRST
    family = LAGRANGE
  []
[]

[ICs]
  [PolycrystalICs]
    op_num = 50
    var_name_base = gr
    [PolycrystalVoronoi]
      grain_num = 50
      rand_seed = 12345
    []
  []
[]

[BCs]
  [Periodic]
    [left_right]
      primary = left
      secondary = right
      translation = '100 0 0'
    []
    [bottom_top]
      primary = bottom
      secondary = top
      translation = '0 100 0'
    []
  []
[]

[Kernels]
  [PolycrystalKernel]
    op_num = 50
    var_name_base = gr
  []
[]

[Materials]
  [gb_evolution]
    type = GBEvolution
    T = 525
    wGB = 6.0
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    length_scale = 1.0e-9
    time_scale = 1.0
  []
[]

[AuxVariables]
  [bnds]
    order = CONSTANT
    family = MONOMIAL
  []
[]

[AuxKernels]
  [bnds]
    type = BndsCalcAux
    variable = bnds
    execute_on = 'initial timestep_end'
  []
[]

[Preconditioning]
  [smp]
    type = SMP
    full = true
  []
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = PJFNK

  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  nl_max_its = 25
  l_tol = 1e-4
  l_max_its = 100

  start_time = 0
  end_time = 1000

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.5
    cutback_factor = 0.5
  []
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
[]