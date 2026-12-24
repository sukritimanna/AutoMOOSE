
[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 128
  ny = 128
  xmin = 0
  xmax = 1000
  ymin = 0
  ymax = 1000
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 25
  var_name_base = gr
  polycrystal_ic_type = Voronoi
  grain_num = 100
[]

[Variables]
  [PolycrystalVariables]
    type = PolycrystalVariablesAction
    op_num = 25
    var_name_base = gr
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalVoronoiIC]
      grain_num = 100
      rand_seed = 12345
    []
  []
[]

[AuxVariables]
  [bnds]
    order = FIRST
    family = LAGRANGE
  []
[]

[AuxKernels]
  [bnds_aux]
    type = BndsCalcAux
    variable = bnds
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24'
    execute_on = 'initial timestep_end'
  []
[]

[Kernels]
  [PolycrystalKernel]
    op_num = 25
    var_name_base = gr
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
  [kappa_op]
    type = GenericConstantMaterial
    prop_names = 'kappa_op'
    prop_values = '0.1'
  []
  [GBEvolution]
    type = GBEvolution
    T = 450
    wGB = 6.0
    GBmob0 = 2.5e-12
    Q = 0.23
    GBenergy = 0.708
    block = 0
  []
[]

[Postprocessors]
  [area]
    type = ElementIntegralVariablePostprocessor
    variable = bnds
    execute_on = 'initial timestep_end'
  []
  [num_nodes]
    type = NumNodes
    execute_on = 'initial timestep_end'
  []
[]

[Executioner]
  type = Transient
  scheme = 'implicit-euler'
  solve_type = NEWTON
  petsc_options_iname = '-pc_type -pc_hypre_type -ksp_gmres_restart'
  petsc_options_value = 'hypre boomeramg 101'
  automatic_scaling = true
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  start_time = 0.0
  end_time = 2000
  dt = 0.5
  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.5
    optimal_iterations = 7
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.7
    cutback_factor_at_failure = 0.5
    dt_min = 1e-4
    dt_max = 5.0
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
