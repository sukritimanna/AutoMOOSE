
# 2D polycrystalline grain growth: GBEvolution + PolycrystalVoronoi
# 50 initial Voronoi grains, T = 525 K, periodic square domain, adaptive time stepping

[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 128
  ny = 128
  xmax = 256
  ymax = 256
  elem_type = QUAD4
[]

[GlobalParams]
  op_num = 10
  var_name_base = gr
  grain_num = 50
[]

[Variables]
  [./gr0]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr1]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr2]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr3]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr4]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr5]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr6]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr7]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr8]
    order = FIRST
    family = LAGRANGE
  [../]
  [./gr9]
    order = FIRST
    family = LAGRANGE
  [../]
[]

[ICs]
  [./gr0_ic]
    type = PolycrystalVoronoi
    variable = gr0
    rand_seed = 42
  [../]
  [./gr1_ic]
    type = PolycrystalVoronoi
    variable = gr1
    rand_seed = 42
  [../]
  [./gr2_ic]
    type = PolycrystalVoronoi
    variable = gr2
    rand_seed = 42
  [../]
  [./gr3_ic]
    type = PolycrystalVoronoi
    variable = gr3
    rand_seed = 42
  [../]
  [./gr4_ic]
    type = PolycrystalVoronoi
    variable = gr4
    rand_seed = 42
  [../]
  [./gr5_ic]
    type = PolycrystalVoronoi
    variable = gr5
    rand_seed = 42
  [../]
  [./gr6_ic]
    type = PolycrystalVoronoi
    variable = gr6
    rand_seed = 42
  [../]
  [./gr7_ic]
    type = PolycrystalVoronoi
    variable = gr7
    rand_seed = 42
  [../]
  [./gr8_ic]
    type = PolycrystalVoronoi
    variable = gr8
    rand_seed = 42
  [../]
  [./gr9_ic]
    type = PolycrystalVoronoi
    variable = gr9
    rand_seed = 42
  [../]
[]

[BCs]
  [./Periodic]
    [./all]
      auto_direction = 'x y'
    [../]
  [../]
[]

[Kernels]
  # Time derivatives
  [./TimeDiff_gr0]
    type = TimeDerivative
    variable = gr0
  [../]
  [./TimeDiff_gr1]
    type = TimeDerivative
    variable = gr1
  [../]
  [./TimeDiff_gr2]
    type = TimeDerivative
    variable = gr2
  [../]
  [./TimeDiff_gr3]
    type = TimeDerivative
    variable = gr3
  [../]
  [./TimeDiff_gr4]
    type = TimeDerivative
    variable = gr4
  [../]
  [./TimeDiff_gr5]
    type = TimeDerivative
    variable = gr5
  [../]
  [./TimeDiff_gr6]
    type = TimeDerivative
    variable = gr6
  [../]
  [./TimeDiff_gr7]
    type = TimeDerivative
    variable = gr7
  [../]
  [./TimeDiff_gr8]
    type = TimeDerivative
    variable = gr8
  [../]
  [./TimeDiff_gr9]
    type = TimeDerivative
    variable = gr9
  [../]

  # Grain-boundary bulk term (GBEvolution energy/mobility)
  [./ACBulk_gr0]
    type = ACGBPoly
    variable = gr0
    mob_name = GBMobility
  [../]
  [./ACBulk_gr1]
    type = ACGBPoly
    variable = gr1
    mob_name = GBMobility
  [../]
  [./ACBulk_gr2]
    type = ACGBPoly
    variable = gr2
    mob_name = GBMobility
  [../]
  [./ACBulk_gr3]
    type = ACGBPoly
    variable = gr3
    mob_name = GBMobility
  [../]
  [./ACBulk_gr4]
    type = ACGBPoly
    variable = gr4
    mob_name = GBMobility
  [../]
  [./ACBulk_gr5]
    type = ACGBPoly
    variable = gr5
    mob_name = GBMobility
  [../]
  [./ACBulk_gr6]
    type = ACGBPoly
    variable = gr6
    mob_name = GBMobility
  [../]
  [./ACBulk_gr7]
    type = ACGBPoly
    variable = gr7
    mob_name = GBMobility
  [../]
  [./ACBulk_gr8]
    type = ACGBPoly
    variable = gr8
    mob_name = GBMobility
  [../]
  [./ACBulk_gr9]
    type = ACGBPoly
    variable = gr9
    mob_name = GBMobility
  [../]

  # Gradient (interface) term
  [./ACInterface_gr0]
    type = ACInterface
    variable = gr0
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./ACInterface_gr1]
    type = ACInterface
    variable = gr1
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./ACInterface_gr2]
    type = ACInterface
    variable = gr2
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./ACInterface_gr3]
    type = ACInterface
    variable = gr3
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./ACInterface_gr4]
    type = ACInterface
    variable = gr4
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./ACInterface_gr5]
    type = ACInterface
    variable = gr5
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./ACInterface_gr6]
    type = ACInterface
    variable = gr6
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./ACInterface_gr7]
    type = ACInterface
    variable = gr7
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./ACInterface_gr8]
    type = ACInterface
    variable = gr8
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
  [./ACInterface_gr9]
    type = ACInterface
    variable = gr9
    kappa_name = kappa_op
    mob_name = GBMobility
  [../]
[]

[Materials]
  [./GBEvolution]
    type = GBEvolution
    T = 525                # K
    wGB = 0.9              # grain boundary width parameter (length units of mesh)
    GBmob0 = 2.5e-6        # reference GB mobility (m^4/(J s))
    Q = 0.23               # activation energy for GB mobility (eV)
    GBenergy = 0.708       # GB energy (J/m^2)
    grain_num = 50
  [../]
  [./kappa_material]
    type = GenericConstantMaterial
    prop_names = 'kappa_op'
    prop_values = '0.4'    # gradient energy coefficient
  [../]
[]

[UserObjects]
  [./grain_tracker_placeholder_unused]
    type = ElementalVariableValue
    variable = gr0
    execute_on = 'initial'
    outputs = none
  [../]
[]

[Postprocessors]
  [./num_grains]
    type = ElementIntegralVariablePostprocessor
    variable = gr0
    execute_on = 'initial timestep_end'
  [../]
  [./dt]
    type = TimestepSize
  [../]
[]

[Preconditioning]
  [./SMP]
    type = SMP
    full = true
  [../]
[]

[Executioner]
  type = Transient
  scheme = 'bdf2'
  solve_type = NEWTON
  petsc_options_iname = '-pc_type -sub_pc_type -ksp_gmres_restart'
  petsc_options_value = 'asm lu 101'
  automatic_scaling = true
  l_max_its = 30
  nl_max_its = 20
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-10
  start_time = 0.0
  end_time = 5000
  dtmin = 1e-4
  dtmax = 50
  [./TimeStepper]
    type = IterationAdaptiveDT
    dt = 0.5
    cutback_factor = 0.8
    growth_factor = 1.2
    optimal_iterations = 8
    iteration_window = 2
  [../]
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
  [./console]
    type = Console
    max_rows = 10
  [../]
[]
