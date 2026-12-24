[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 20
  ny = 20
  xmin = 0
  xmax = 1000
  ymin = 0
  ymax = 1000
  uniform_refine = 2
[]

[GlobalParams]
  op_num = 8
  var_name_base = gr
[]

[Variables]
  [PolycrystalVariables]
  []
[]

[AuxVariables]
  [bnds]
    order = FIRST
    family = LAGRANGE
  []
[]

[ICs]
  [PolycrystalICs]
    [PolycrystalVoronoi]
      grain_num = 100
      rand_seed = 42
    []
  []
[]

[Modules]
  [PhaseField]
    [GrainGrowth]
      variable_mobility = false
    []
  []
[]

[AuxKernels]
  [bnds_aux]
    type = BndsCalcAux
    variable = bnds
    var_name_base = gr
    op_num = 8
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7'
    execute_on = 'initial timestep_end'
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
  [CuGrGr]
    type = GBEvolution
    T = 450
    wGB = 15
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    molar_volume_value = 7.11e-6
    length_scale = 1e-9
    time_scale = 1e-9
  []
[]

[Postprocessors]
  [dt]
    type = TimestepSize
  []
  [n_nodes]
    type = NumNodes
  []
  [n_dofs]
    type = NumDOFs
  []
  [avg_bnds]
    type = ElementAverageValue
    variable = bnds
  []
  [free_energy_proxy]
    type = ElementIntegralVariablePostprocessor
    variable = bnds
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
  petsc_options_iname = '-pc_type -pc_asm_overlap -sub_pc_type -ksp_type -ksp_gmres_restart'
  petsc_options_value = 'asm      1              ilu          gmres     31'
  l_tol = 1e-4
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  start_time = 0
  end_time = 5000
  num_steps = 300
  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 5
    cutback_factor = 0.8
    growth_factor = 1.25
    optimal_iterations = 8
    linear_iteration_ratio = 100
  []
  [Adaptivity]
    initial_adaptivity = 2
    refine_fraction = 0.8
    coarsen_fraction = 0.05
    max_h_level = 3
  []
[]

[Adaptivity]
  initial_steps = 2
  max_h_level = 3
  marker = error_marker
  initial_marker = error_marker
  [Indicators]
    [bnds_jump]
      type = GradientJumpIndicator
      variable = bnds
    []
  []
  [Markers]
    [error_marker]
      type = ErrorFractionMarker
      indicator = bnds_jump
      refine = 0.8
      coarsen = 0.05
    []
  []
[]

[Outputs]
  exodus = true
  csv = true
  perf_graph = true
[]