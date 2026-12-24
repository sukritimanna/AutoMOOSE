[GlobalParams]
  op_num = 50
  var_name_base = gr
[]

[Mesh]
  [generated_mesh]
    type = GeneratedMeshGenerator
    dim = 2
    nx = 100
    ny = 100
    xmin = 0
    xmax = 500
    ymin = 0
    ymax = 500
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
      grain_num = 50
      rand_seed = 13579
    []
  []
[]

[Kernels]
  [PolycrystalKernel]
  []
[]

[Materials]
  [grain_boundary_evolution]
    type = GBEvolution
    T = 500
    wGB = 14
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
  []
[]

[BCs]
  [Periodic]
    [all_periodic]
      auto_direction = 'x y'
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

  petsc_options_iname = '-pc_type -sub_pc_type -pc_asm_overlap'
  petsc_options_value = 'asm ilu 2'

  nl_abs_tol = 1e-10
  nl_rel_tol = 1e-8
  nl_max_its = 20
  l_tol = 1e-4
  l_max_its = 60

  start_time = 0
  end_time = 1000

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 1
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.5
    cutback_factor = 0.5
    dtmin = 1e-6
    dtmax = 25
  []
[]

[Outputs]
  exodus = true
  csv = true
  execute_on = 'initial timestep_end'
[]