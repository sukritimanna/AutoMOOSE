
[Tests]
[]

[Mesh]
  [GeneratedMesh]
    type = GeneratedMesh
    dim = 2
    nx = 200
    ny = 200
    xmax = 500
    ymax = 500
    elem_type = QUAD4
  []
[]

[GlobalParams]
  op_num = 20
  var_name_base = gr
  grain_num = 20
[]

[Variables]
  [PolycrystalVariables]
    type = PolycrystallineVariablesAction
    op_num = 20
    var_name_base = gr
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalVoronoiIC]
      type = PolycrystalVoronoi
      grain_num = 20
      rand_seed = 12345
    []
  []
[]

[BCs]
  [Periodic]
    [all]
      variable = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19'
      auto_direction = 'x y'
    []
  []
[]

[Kernels]
  [PolycrystalKernel]
    op_num = 20
    var_name_base = gr
  []
[]

[AuxVariables]
  [bnds]
    order = FIRST
    family = LAGRANGE
  []
[]

[AuxKernels]
  [bnds_calc]
    type = BndsCalcAux
    variable = bnds
    op_num = 20
    var_name_base = gr
    execute_on = 'initial timestep_end'
  []
[]

[Materials]
  [kappa]
    type = GenericConstantMaterial
    prop_names = 'kappa_op'
    prop_values = '0.1'
  []
  [GBmob]
    type = GBEvolution
    T = 450 # K
    wGB = 6 # um
    GBmob0 = 2.5e-6 # m^4/(J*s)
    Q = 0.23 # eV
    GBenergy = 0.708 # J/m^2
    block = 0
  []
[]

[Postprocessors]
  [dt]
    type = TimestepSize
    execute_on = 'initial timestep_end'
  []
  [num_dofs]
    type = NumDOF
    execute_on = 'initial'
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
  scheme = 'implicit-euler'
  solve_type = 'PJFNK'
  petsc_options_iname = '-pc_type -sub_pc_type -ksp_gmres_restart'
  petsc_options_value = 'asm lu 101'
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  start_time = 0
  end_time = 2000
  dt = 1
  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 1
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.8
    cutback_factor_at_failure = 0.5
    dt_min = 1e-3
    dt_max = 20
  []
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
  [console]
    type = Console
    max_rows = 10
  []
[]
