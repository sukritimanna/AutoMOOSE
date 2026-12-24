[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 64
  ny = 64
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
    family = LAGRANGE
    order = FIRST
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalVoronoi]
      grain_num = 50
      rand_seed = 12345
    []
  []
[]

[BCs]
  [Periodic]
    [x_periodic]
      primary = right
      secondary = left
      translation = '100 0 0'
    []
    [y_periodic]
      primary = top
      secondary = bottom
      translation = '0 100 0'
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
    wGB = 5
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    length_scale = 1e-9
    time_scale = 1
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
  solve_type = NEWTON

  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  nl_max_its = 20
  l_tol = 1e-4
  l_max_its = 50

  petsc_options_iname = '-pc_type -sub_pc_type -pc_asm_overlap'
  petsc_options_value = 'asm ilu 1'

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.25
    cutback_factor = 0.5
  []

  end_time = 50
[]

[Outputs]
  exodus = true
  csv = true
  [console]
    type = Console
    output_linear = false
  []
[]