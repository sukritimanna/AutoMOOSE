[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 96
  ny = 96
  xmin = 0
  xmax = 1000
  ymin = 0
  ymax = 1000
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 100
  var_name_base = gr
[]

[Variables]
  [PolycrystalVariables]
    family = LAGRANGE
    order = FIRST
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalVoronoi]
      grain_num = 100
      rand_seed = 12345
      coloring_algorithm = jp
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

[Materials]
  [grain_boundary_evolution]
    type = GBEvolution
    T = 525
    wGB = 14
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    length_scale = 1e-9
    time_scale = 1.0
  []
[]

[Modules]
  [PhaseField]
    [GrainGrowth]
      [PolycrystalKernel]
      []
    []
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
  nl_max_its = 20
  l_tol = 1e-4
  l_max_its = 50

  start_time = 0
  end_time = 1000
  num_steps = 100000

  petsc_options_iname = '-pc_type -sub_pc_type -pc_asm_overlap'
  petsc_options_value = 'asm ilu 1'

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    dtmin = 1e-8
    dtmax = 10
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
  [console]
    type = Console
    output_linear = false
  []
[]