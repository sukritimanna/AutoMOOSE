
[Mesh]
  [gen]
    type = GeneratedMeshGenerator
    dim = 2
    nx = 128
    ny = 128
    xmax = 512
    ymax = 512
  []
[]

[GlobalParams]
  op_num = 50
  var_name_base = gr
  int_width = 6
[]

[Variables]
  [PolycrystalVariables]
  []
[]

[ICs]
  [PolycrystalICs]
    [./VoronoiIC]
      grain_num = 50
      rand_seed = 10
      coloring_algorithm = jp
    [../]
  []
[]

[BCs]
  [Periodic]
    [./all]
      auto_direction = 'x y'
    [../]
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
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
    execute_on = timestep_end
  []
[]

[Materials]
  [GBEvolution]
    type = GBEvolution
    T = 550
    wGB = 6
    GBmob0 = 2.5e-6
    Q = 0.23
    GBenergy = 0.708
  []
  [ACGBPoly]
    type = ACGBPoly
    f_name = F
    mob_name = L
    kappa_name = kappa_op
    wGB = 6
  []
  [ACInterface]
    type = ACInterface
    kappa_name = kappa_op
    mob_name = L
  []
[]

[Postprocessors]
  [num_grains]
    type = FeatureFloodCount
    variable = bnds
    threshold = 0.7
    execute_on = 'initial timestep_end'
  []
  [dt]
    type = TimestepSize
    execute_on = 'initial timestep_end'
  []
  [total_area]
    type = VolumePostprocessor
    execute_on = 'initial timestep_end'
  []
[]

[UserObjects]
  [terminator]
    type = Terminator
    expression = 'num_grains <= 1'
  []
[]

[Executioner]
  type = Transient
  scheme = bdf2
  solve_type = NEWTON
  petsc_options_iname = '-pc_type -pc_hypre_type -ksp_gmres_restart'
  petsc_options_value = 'hypre boomeramg 101'
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  start_time = 0.0
  end_time = 500
  dt = 0.5
  dtmin = 1e-4
  dtmax = 5.0
  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.5
    dtmin = 1e-4
    dtmax = 5.0
    growth_factor = 1.2
    cutback_factor = 0.5
    optimal_iterations = 8
    iteration_window = 2
  []
[]

[Outputs]
  print_linear_residuals = false
  [out]
    type = Exodus
    execute_on = 'initial timestep_end'
    interval = 10
  []
  [csv]
    type = CSV
    execute_on = 'initial timestep_end'
  []
[]
