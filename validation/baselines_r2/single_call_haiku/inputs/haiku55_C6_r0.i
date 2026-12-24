
[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 200
  ny = 200
  xmin = 0
  xmax = 1000
  ymin = 0
  ymax = 1000
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 100
  var_name_base = gr
  T = 500
  wGB = 0.5
  GBmob0 = 2.5e-6
  Q = 0.0
  GBenergy = 0.708
  kappa_name = kappa_op
  mob_name = L
[]

[Modules]
  [PhaseField]
    [PolycrystalVariables]
    []
  []
[]

[Variables]
  [PolycrystalVariables]
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalVoronoiIC]
      type = PolycrystalVoronoi
      grain_num = 100
      rand_seed = 42
      int_width = 0.5
    []
  []
[]

[Kernels]
  [PolycrystalKernel]
  []
[]

[AuxVariables]
  [bnds]
  []
[]

[AuxKernels]
  [bnds]
    type = BndsCalcAux
    variable = bnds
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9'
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
  [GBEvolution]
    type = GBEvolution
    block = 0
    solve_type = NEWTON
  []
  [kappa_op]
    type = GenericConstantMaterial
    prop_names = 'kappa_op'
    prop_values = '0.1'
  []
[]

[Postprocessors]
  [num_grains]
    type = ElementAverageValue
    variable = bnds
    execute_on = 'initial timestep_end'
  []
  [dt]
    type = TimestepSize
    execute_on = 'initial timestep_end'
  []
[]

[UserObjects]
  [terminator]
    type = Terminator
    expression = 'num_grains > 0.99'
    message = 'Stopping: boundary indicator saturated.'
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
  solve_type = NEWTON
  petsc_options_iname = '-pc_type -ksp_gmres_restart -sub_pc_type -sub_pc_factor_shift_type'
  petsc_options_value = 'asm 101 lu NONZERO'
  l_max_its = 30
  nl_max_its = 20
  l_tol = 1.0e-4
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10
  start_time = 0.0
  end_time = 5000
  dtmin = 1.0e-4
  dtmax = 50
  num_steps = 10000
  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.1
    optimal_iterations = 7
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.8
    cutback_factor_at_failure = 0.5
  []
  [Quadrature]
    order = FIFTH
    side_order = SEVENTH
  []
[]

[Outputs]
  print_linear_residuals = false
  perf_graph = true
  [exodus]
    type = Exodus
    time_step_interval = 10
  []
  [console]
    type = Console
    max_rows = 10
  []
[]
