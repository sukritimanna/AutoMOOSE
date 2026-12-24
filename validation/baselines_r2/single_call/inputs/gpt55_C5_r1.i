[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 64
  ny = 64
  xmin = 0
  xmax = 500
  ymin = 0
  ymax = 500
  elem_type = QUAD4

  [Periodic]
    [x]
      primary = left
      secondary = right
      translation = '500 0 0'
    []
    [y]
      primary = bottom
      secondary = top
      translation = '0 500 0'
    []
  []
[]

[GlobalParams]
  op_num = 50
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
      grain_num = 50
      rand_seed = 12345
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
    T = 550
    wGB = 14
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
  []
[]

[Preconditioning]
  [SMP]
    type = SMP
    full = true
  []
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = PJFNK

  petsc_options_iname = '-pc_type -sub_pc_type -pc_asm_overlap'
  petsc_options_value = 'asm ilu 1'

  l_max_its = 50
  nl_max_its = 25
  l_tol = 1e-4
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10

  start_time = 0
  end_time = 1000

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    dtmin = 1e-6
    dtmax = 10
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.5
    cutback_factor = 0.5
  []
[]

[Postprocessors]
  [dt]
    type = TimestepSize
  []
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
[]