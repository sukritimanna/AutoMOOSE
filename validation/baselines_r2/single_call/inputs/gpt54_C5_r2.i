[Mesh]
  [gen]
    type = GeneratedMeshGenerator
    dim = 2
    nx = 128
    ny = 128
    xmin = 0.0
    xmax = 1.0
    ymin = 0.0
    ymax = 1.0
  []
  [pm]
    type = PeriodicMeshGenerator
    input = gen
    transform = 'translate_x translate_y'
    vector_value = '1 0 0  0 1 0'
  []
[]

[GlobalParams]
  op_num = 50
  var_name_base = gr
[]

[Variables]
[]

[ICs]
  [poly_ic]
    type = PolycrystalVoronoi
    op_num = 50
    variable_base = gr
    rand_seed = 12345
    columnar_3D = false
  []
[]

[Modules]
  [PhaseField]
    [GrainGrowth]
      variable_base = gr
      op_num = 50
      model = GBEvolution
      periodic = true
      T = 550
    []
  []
[]

[Materials]
  [consts]
    type = GenericConstantMaterial
    prop_names = 'L gamma kappa w'
    prop_values = '1.0 1.0 1.0 1.0'
  []
[]

[Executioner]
  type = Transient
  solve_type = PJFNK
  scheme = bdf2
  l_tol = 1e-6
  nl_rel_tol = 1e-8
  nl_abs_tol = 1e-11
  nl_max_its = 20
  dt = 1e-3
  dtmin = 1e-6
  end_time = 1.0

  [TimeStepper]
    type = IterationAdaptiveDT
    dt = 1e-3
    optimal_iterations = 8
    iteration_window = 2
    growth_factor = 1.2
    cutback_factor = 0.5
    dt_min = 1e-6
    dt_max = 1e-2
  []
[]

[Preconditioning]
  [smp]
    type = SMP
    full = true
  []
[]

[Outputs]
  exodus = true
  csv = true
[]