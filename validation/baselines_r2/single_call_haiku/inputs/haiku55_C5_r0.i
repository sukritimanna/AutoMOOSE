
# 2D polycrystalline grain growth: GBEvolution + PolycrystalVoronoi IC
# 50 Voronoi grains, T = 550 K, periodic square domain, adaptive time stepping

[GlobalParams]
  op_num = 50
  var_name_base = gr
[]

[Mesh]
  [generated]
    type = GeneratedMeshGenerator
    dim = 2
    nx = 200
    ny = 200
    xmax = 1000
    ymax = 1000
  []
[]

[Problem]
  solve = true
[]

[Variables]
  [PolycrystalVariables]
    type = PolycrystalVariablesAction
  []
[]

[ICs]
  [PolycrystalICs]
    polycrystal_ic_type = voronoi
  []
[]

[Kernels]
  [PolycrystalKernel]
    type = PolycrystalKernelAction
  []
[]

[BCs]
  [Periodic]
    [all]
      auto_direction = 'x y'
      variable = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9
                  gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19
                  gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29
                  gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39
                  gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49'
    []
  []
[]

[Materials]
  # Grain boundary energy and mobility model (temperature 550 K)
  [GBEvolution]
    type = GBEvolution
    T = 550
    wGB = 15              # GB width parameter
    GBmob0 = 2.5e-6       # GB mobility prefactor
    Q = 0.23              # activation energy for GB mobility
    GBenergy = 0.708      # GB energy
    block = 0
  []
  # Constant interface properties used by the polycrystal kernels
  [consts]
    type = GenericConstantMaterial
    prop_names = 'L kappa_op'
    prop_values = '1.0 1.0'
    block = 0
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
  scheme = 'implicit-euler'
  solve_type = NEWTON
  petsc_options_iname = '-pc_type -ksp_gmres_restart'
  petsc_options_value = 'asm      101'
  l_max_its = 30
  l_tol = 1.0e-4
  nl_max_its = 20
  nl_rel_tol = 1.0e-8
  nl_abs_tol = 1.0e-10

  start_time = 0.0
  end_time = 2000
  dt = 1.0

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 1.0
    cutback_factor = 0.8
    growth_factor = 1.2
    optimal_iterations = 8
    iteration_window = 2
    dt_min = 1.0e-3
    dt_max = 50
  []
[]

[Postprocessors]
  [total_area_gr0]
    type = ElementIntegralVariablePostprocessor
    variable = gr0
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
