[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 100
  ny = 100
  xmin = 0
  xmax = 500
  ymin = 0
  ymax = 500
[]

[GlobalParams]
  op_num = 16
  var_name_base = gr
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
    [x_periodic]
      auto_direction = x
    []
    [y_periodic]
      auto_direction = y
    []
  []
[]

[Kernels]
  [PolycrystalKernel]
  []
[]

[Materials]
  [gb_evolution]
    type = GBEvolution
    T = 525
    wGB = 10
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    length_scale = 1.0e-9
    time_scale = 1.0e-9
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
  petsc_options_iname = '-pc_type -sub_pc_type -sub_pc_factor_shift_type'
  petsc_options_value = 'asm lu nonzero'
  nl_abs_tol = 1e-10
  nl_rel_tol = 1e-8
  l_tol = 1e-4
  l_max_its = 100
  nl_max_its = 20
  start_time = 0
  end_time = 1000

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.01
    dtmin = 1e-8
    dtmax = 10
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.25
    cutback_factor = 0.5
  []
[]

[Outputs]
  exodus = true
  csv = true
[]