[GlobalParams]
  op_num = 12
  var_name_base = gr
[]

[Mesh]
  [generated]
    type = GeneratedMeshGenerator
    dim = 2
    nx = 100
    ny = 100
    xmin = 0
    xmax = 1000
    ymin = 0
    ymax = 1000
    elem_type = QUAD4
  []
[]

[Variables]
  [PolycrystalVariables]
    order = FIRST
    family = LAGRANGE
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalVoronoi]
      grain_num = 100
      rand_seed = 12345
    []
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
  [PolycrystalKernel]
    mob_name = L
    kappa_name = kappa_op
  []
[]

[Materials]
  [gb_evolution]
    type = GBEvolution
    T = 500
    wGB = 14
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    molar_volume = 7.11e-6
    length_scale = 1.0e-9
    time_scale = 1.0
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
  solve_type = PJFNK
  scheme = bdf2

  nl_abs_tol = 1e-10
  nl_rel_tol = 1e-8
  nl_max_its = 25
  l_tol = 1e-4
  l_max_its = 100

  petsc_options_iname = '-pc_type -sub_pc_type -pc_asm_overlap'
  petsc_options_value = 'asm lu 2'

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.5
    cutback_factor = 0.5
  []

  dtmin = 1e-8
  dtmax = 10
  end_time = 200
[]

[Outputs]
  exodus = true
  print_linear_residuals = false
[]