
[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 200
  ny = 200
  xmax = 1000
  ymax = 1000
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 50
  var_name_base = gr
  T = 525
[]

[Modules]
  [PhaseField]
  []
[]

[Variables]
  [PolycrystalVariables]
    op_num = 50
    var_name_base = gr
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
    [VoronoiIC]
      type = PolycrystalVoronoi
      grain_num = 50
      rand_seed = 4242
    []
  []
[]

[Kernels]
  [PolycrystalKernel]
    op_num = 50
    var_name_base = gr
  []
[]

[AuxKernels]
  [bnds_calc]
    type = BndsCalc
    variable = bnds
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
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
    T = 525
    wGB = 6
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
    block = 0
  []
[]

[Postprocessors]
  [num_dofs]
    type = NumDOFs
  []
  [dt]
    type = TimestepSize
  []
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON
  petsc_options_iname = '-pc_type -pc_hypre_type -ksp_gmres_restart'
  petsc_options_value = 'hypre boomeramg 31'
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  start_time = 0
  end_time = 5000
  dtmin = 1e-4
  dtmax = 50
  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 1
    optimal_iterations = 7
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.7
  []
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
[]
