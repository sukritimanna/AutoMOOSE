# 2D polycrystalline grain growth using the phase_field module
# GBEvolution material model with PolycrystalVoronoi initial condition
# Periodic square domain, 100 initial grains, adaptive time stepping

[Mesh]
  type = GeneratedMesh
  dim = 2
  nx = 64
  ny = 64
  xmin = 0.0
  xmax = 1.0
  ymin = 0.0
  ymax = 1.0
[]

[GlobalParams]
  op_num = 100
  var_name_base = gr
[]

[Variables]
  [./gr0]
  [../]
  [./gr1]
  [../]
  [./gr2]
  [../]
  [./gr3]
  [../]
  [./gr4]
  [../]
  [./gr5]
  [../]
  [./gr6]
  [../]
  [./gr7]
  [../]
  [./gr8]
  [../]
  [./gr9]
  [../]
  [./gr10]
  [../]
  [./gr11]
  [../]
  [./gr12]
  [../]
  [./gr13]
  [../]
  [./gr14]
  [../]
  [./gr15]
  [../]
  [./gr16]
  [../]
  [./gr17]
  [../]
  [./gr18]
  [../]
  [./gr19]
  [../]
  [./gr20]
  [../]
  [./gr21]
  [../]
  [./gr22]
  [../]
  [./gr23]
  [../]
  [./gr24]
  [../]
  [./gr25]
  [../]
  [./gr26]
  [../]
  [./gr27]
  [../]
  [./gr28]
  [../]
  [./gr29]
  [../]
  [./gr30]
  [../]
  [./gr31]
  [../]
  [./gr32]
  [../]
  [./gr33]
  [../]
  [./gr34]
  [../]
  [./gr35]
  [../]
  [./gr36]
  [../]
  [./gr37]
  [../]
  [./gr38]
  [../]
  [./gr39]
  [../]
  [./gr40]
  [../]
  [./gr41]
  [../]
  [./gr42]
  [../]
  [./gr43]
  [../]
  [./gr44]
  [../]
  [./gr45]
  [../]
  [./gr46]
  [../]
  [./gr47]
  [../]
  [./gr48]
  [../]
  [./gr49]
  [../]
  [./gr50]
  [../]
  [./gr51]
  [../]
  [./gr52]
  [../]
  [./gr53]
  [../]
  [./gr54]
  [../]
  [./gr55]
  [../]
  [./gr56]
  [../]
  [./gr57]
  [../]
  [./gr58]
  [../]
  [./gr59]
  [../]
  [./gr60]
  [../]
  [./gr61]
  [../]
  [./gr62]
  [../]
  [./gr63]
  [../]
  [./gr64]
  [../]
  [./gr65]
  [../]
  [./gr66]
  [../]
  [./gr67]
  [../]
  [./gr68]
  [../]
  [./gr69]
  [../]
  [./gr70]
  [../]
  [./gr71]
  [../]
  [./gr72]
  [../]
  [./gr73]
  [../]
  [./gr74]
  [../]
  [./gr75]
  [../]
  [./gr76]
  [../]
  [./gr77]
  [../]
  [./gr78]
  [../]
  [./gr79]
  [../]
  [./gr80]
  [../]
  [./gr81]
  [../]
  [./gr82]
  [../]
  [./gr83]
  [../]
  [./gr84]
  [../]
  [./gr85]
  [../]
  [./gr86]
  [../]
  [./gr87]
  [../]
  [./gr88]
  [../]
  [./gr89]
  [../]
  [./gr90]
  [../]
  [./gr91]
  [../]
  [./gr92]
  [../]
  [./gr93]
  [../]
  [./gr94]
  [../]
  [./gr95]
  [../]
  [./gr96]
  [../]
  [./gr97]
  [../]
  [./gr98]
  [../]
  [./gr99]
  [../]
[]

[ICs]
  [./PolycrystalIC]
    type = PolycrystalVoronoi
    op_num = 100
    variable = gr0
    grain_num = 100
    rand_seed = 12345
  [../]
[]

[BCs]
  [./Periodic]
    [./x]
      auto_direction = 'x'
    [../]
    [./y]
      auto_direction = 'y'
    [../]
  [../]
[]

[Kernels]
  [./time]
    type = TimeDerivative
    variable = gr0
  [../]
  [./aniso0]
    type = ACGrGrPoly
    variable = gr0
    v = 'gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr0]
    type = ACInterface
    variable = gr0
    mob_name = L
    kappa_name = kappa
  [../]

  [./time1]
    type = TimeDerivative
    variable = gr1
  [../]
  [./aniso1]
    type = ACGrGrPoly
    variable = gr1
    v = 'gr0 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr1]
    type = ACInterface
    variable = gr1
    mob_name = L
    kappa_name = kappa
  [../]

  [./time2]
    type = TimeDerivative
    variable = gr2
  [../]
  [./aniso2]
    type = ACGrGrPoly
    variable = gr2
    v = 'gr0 gr1 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr2]
    type = ACInterface
    variable = gr2
    mob_name = L
    kappa_name = kappa
  [../]

  [./time3]
    type = TimeDerivative
    variable = gr3
  [../]
  [./aniso3]
    type = ACGrGrPoly
    variable = gr3
    v = 'gr0 gr1 gr2 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr3]
    type = ACInterface
    variable = gr3
    mob_name = L
    kappa_name = kappa
  [../]

  [./time4]
    type = TimeDerivative
    variable = gr4
  [../]
  [./aniso4]
    type = ACGrGrPoly
    variable = gr4
    v = 'gr0 gr1 gr2 gr3 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr4]
    type = ACInterface
    variable = gr4
    mob_name = L
    kappa_name = kappa
  [../]

  [./time5]
    type = TimeDerivative
    variable = gr5
  [../]
  [./aniso5]
    type = ACGrGrPoly
    variable = gr5
    v = 'gr0 gr1 gr2 gr3 gr4 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr5]
    type = ACInterface
    variable = gr5
    mob_name = L
    kappa_name = kappa
  [../]

  [./time6]
    type = TimeDerivative
    variable = gr6
  [../]
  [./aniso6]
    type = ACGrGrPoly
    variable = gr6
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr6]
    type = ACInterface
    variable = gr6
    mob_name = L
    kappa_name = kappa
  [../]

  [./time7]
    type = TimeDerivative
    variable = gr7
  [../]
  [./aniso7]
    type = ACGrGrPoly
    variable = gr7
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr7]
    type = ACInterface
    variable = gr7
    mob_name = L
    kappa_name = kappa
  [../]

  [./time8]
    type = TimeDerivative
    variable = gr8
  [../]
  [./aniso8]
    type = ACGrGrPoly
    variable = gr8
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr8]
    type = ACInterface
    variable = gr8
    mob_name = L
    kappa_name = kappa
  [../]

  [./time9]
    type = TimeDerivative
    variable = gr9
  [../]
  [./aniso9]
    type = ACGrGrPoly
    variable = gr9
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr9]
    type = ACInterface
    variable = gr9
    mob_name = L
    kappa_name = kappa
  [../]

  [./time10]
    type = TimeDerivative
    variable = gr10
  [../]
  [./aniso10]
    type = ACGrGrPoly
    variable = gr10
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr10]
    type = ACInterface
    variable = gr10
    mob_name = L
    kappa_name = kappa
  [../]

  [./time11]
    type = TimeDerivative
    variable = gr11
  [../]
  [./aniso11]
    type = ACGrGrPoly
    variable = gr11
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr11]
    type = ACInterface
    variable = gr11
    mob_name = L
    kappa_name = kappa
  [../]

  [./time12]
    type = TimeDerivative
    variable = gr12
  [../]
  [./aniso12]
    type = ACGrGrPoly
    variable = gr12
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr12]
    type = ACInterface
    variable = gr12
    mob_name = L
    kappa_name = kappa
  [../]

  [./time13]
    type = TimeDerivative
    variable = gr13
  [../]
  [./aniso13]
    type = ACGrGrPoly
    variable = gr13
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr13]
    type = ACInterface
    variable = gr13
    mob_name = L
    kappa_name = kappa
  [../]

  [./time14]
    type = TimeDerivative
    variable = gr14
  [../]
  [./aniso14]
    type = ACGrGrPoly
    variable = gr14
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr14]
    type = ACInterface
    variable = gr14
    mob_name = L
    kappa_name = kappa
  [../]

  [./time15]
    type = TimeDerivative
    variable = gr15
  [../]
  [./aniso15]
    type = ACGrGrPoly
    variable = gr15
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr15]
    type = ACInterface
    variable = gr15
    mob_name = L
    kappa_name = kappa
  [../]

  [./time16]
    type = TimeDerivative
    variable = gr16
  [../]
  [./aniso16]
    type = ACGrGrPoly
    variable = gr16
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr16]
    type = ACInterface
    variable = gr16
    mob_name = L
    kappa_name = kappa
  [../]

  [./time17]
    type = TimeDerivative
    variable = gr17
  [../]
  [./aniso17]
    type = ACGrGrPoly
    variable = gr17
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr17]
    type = ACInterface
    variable = gr17
    mob_name = L
    kappa_name = kappa
  [../]

  [./time18]
    type = TimeDerivative
    variable = gr18
  [../]
  [./aniso18]
    type = ACGrGrPoly
    variable = gr18
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr18]
    type = ACInterface
    variable = gr18
    mob_name = L
    kappa_name = kappa
  [../]

  [./time19]
    type = TimeDerivative
    variable = gr19
  [../]
  [./aniso19]
    type = ACGrGrPoly
    variable = gr19
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr19]
    type = ACInterface
    variable = gr19
    mob_name = L
    kappa_name = kappa
  [../]

  [./time20]
    type = TimeDerivative
    variable = gr20
  [../]
  [./aniso20]
    type = ACGrGrPoly
    variable = gr20
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr20]
    type = ACInterface
    variable = gr20
    mob_name = L
    kappa_name = kappa
  [../]

  [./time21]
    type = TimeDerivative
    variable = gr21
  [../]
  [./aniso21]
    type = ACGrGrPoly
    variable = gr21
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr21]
    type = ACInterface
    variable = gr21
    mob_name = L
    kappa_name = kappa
  [../]

  [./time22]
    type = TimeDerivative
    variable = gr22
  [../]
  [./aniso22]
    type = ACGrGrPoly
    variable = gr22
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr22]
    type = ACInterface
    variable = gr22
    mob_name = L
    kappa_name = kappa
  [../]

  [./time23]
    type = TimeDerivative
    variable = gr23
  [../]
  [./aniso23]
    type = ACGrGrPoly
    variable = gr23
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr23]
    type = ACInterface
    variable = gr23
    mob_name = L
    kappa_name = kappa
  [../]

  [./time24]
    type = TimeDerivative
    variable = gr24
  [../]
  [./aniso24]
    type = ACGrGrPoly
    variable = gr24
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr24]
    type = ACInterface
    variable = gr24
    mob_name = L
    kappa_name = kappa
  [../]

  [./time25]
    type = TimeDerivative
    variable = gr25
  [../]
  [./aniso25]
    type = ACGrGrPoly
    variable = gr25
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr25]
    type = ACInterface
    variable = gr25
    mob_name = L
    kappa_name = kappa
  [../]

  [./time26]
    type = TimeDerivative
    variable = gr26
  [../]
  [./aniso26]
    type = ACGrGrPoly
    variable = gr26
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr26]
    type = ACInterface
    variable = gr26
    mob_name = L
    kappa_name = kappa
  [../]

  [./time27]
    type = TimeDerivative
    variable = gr27
  [../]
  [./aniso27]
    type = ACGrGrPoly
    variable = gr27
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr27]
    type = ACInterface
    variable = gr27
    mob_name = L
    kappa_name = kappa
  [../]

  [./time28]
    type = TimeDerivative
    variable = gr28
  [../]
  [./aniso28]
    type = ACGrGrPoly
    variable = gr28
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr28]
    type = ACInterface
    variable = gr28
    mob_name = L
    kappa_name = kappa
  [../]

  [./time29]
    type = TimeDerivative
    variable = gr29
  [../]
  [./aniso29]
    type = ACGrGrPoly
    variable = gr29
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr29]
    type = ACInterface
    variable = gr29
    mob_name = L
    kappa_name = kappa
  [../]

  [./time30]
    type = TimeDerivative
    variable = gr30
  [../]
  [./aniso30]
    type = ACGrGrPoly
    variable = gr30
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr30]
    type = ACInterface
    variable = gr30
    mob_name = L
    kappa_name = kappa
  [../]

  [./time31]
    type = TimeDerivative
    variable = gr31
  [../]
  [./aniso31]
    type = ACGrGrPoly
    variable = gr31
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr31]
    type = ACInterface
    variable = gr31
    mob_name = L
    kappa_name = kappa
  [../]

  [./time32]
    type = TimeDerivative
    variable = gr32
  [../]
  [./aniso32]
    type = ACGrGrPoly
    variable = gr32
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr32]
    type = ACInterface
    variable = gr32
    mob_name = L
    kappa_name = kappa
  [../]

  [./time33]
    type = TimeDerivative
    variable = gr33
  [../]
  [./aniso33]
    type = ACGrGrPoly
    variable = gr33
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr33]
    type = ACInterface
    variable = gr33
    mob_name = L
    kappa_name = kappa
  [../]

  [./time34]
    type = TimeDerivative
    variable = gr34
  [../]
  [./aniso34]
    type = ACGrGrPoly
    variable = gr34
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr34]
    type = ACInterface
    variable = gr34
    mob_name = L
    kappa_name = kappa
  [../]

  [./time35]
    type = TimeDerivative
    variable = gr35
  [../]
  [./aniso35]
    type = ACGrGrPoly
    variable = gr35
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr35]
    type = ACInterface
    variable = gr35
    mob_name = L
    kappa_name = kappa
  [../]

  [./time36]
    type = TimeDerivative
    variable = gr36
  [../]
  [./aniso36]
    type = ACGrGrPoly
    variable = gr36
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr36]
    type = ACInterface
    variable = gr36
    mob_name = L
    kappa_name = kappa
  [../]

  [./time37]
    type = TimeDerivative
    variable = gr37
  [../]
  [./aniso37]
    type = ACGrGrPoly
    variable = gr37
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr37]
    type = ACInterface
    variable = gr37
    mob_name = L
    kappa_name = kappa
  [../]

  [./time38]
    type = TimeDerivative
    variable = gr38
  [../]
  [./aniso38]
    type = ACGrGrPoly
    variable = gr38
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr38]
    type = ACInterface
    variable = gr38
    mob_name = L
    kappa_name = kappa
  [../]

  [./time39]
    type = TimeDerivative
    variable = gr39
  [../]
  [./aniso39]
    type = ACGrGrPoly
    variable = gr39
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr39]
    type = ACInterface
    variable = gr39
    mob_name = L
    kappa_name = kappa
  [../]

  [./time40]
    type = TimeDerivative
    variable = gr40
  [../]
  [./aniso40]
    type = ACGrGrPoly
    variable = gr40
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr40]
    type = ACInterface
    variable = gr40
    mob_name = L
    kappa_name = kappa
  [../]

  [./time41]
    type = TimeDerivative
    variable = gr41
  [../]
  [./aniso41]
    type = ACGrGrPoly
    variable = gr41
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr41]
    type = ACInterface
    variable = gr41
    mob_name = L
    kappa_name = kappa
  [../]

  [./time42]
    type = TimeDerivative
    variable = gr42
  [../]
  [./aniso42]
    type = ACGrGrPoly
    variable = gr42
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr43 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr42]
    type = ACInterface
    variable = gr42
    mob_name = L
    kappa_name = kappa
  [../]

  [./time43]
    type = TimeDerivative
    variable = gr43
  [../]
  [./aniso43]
    type = ACGrGrPoly
    variable = gr43
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr44 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr43]
    type = ACInterface
    variable = gr43
    mob_name = L
    kappa_name = kappa
  [../]

  [./time44]
    type = TimeDerivative
    variable = gr44
  [../]
  [./aniso44]
    type = ACGrGrPoly
    variable = gr44
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr45 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr44]
    type = ACInterface
    variable = gr44
    mob_name = L
    kappa_name = kappa
  [../]

  [./time45]
    type = TimeDerivative
    variable = gr45
  [../]
  [./aniso45]
    type = ACGrGrPoly
    variable = gr45
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr46 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr45]
    type = ACInterface
    variable = gr45
    mob_name = L
    kappa_name = kappa
  [../]

  [./time46]
    type = TimeDerivative
    variable = gr46
  [../]
  [./aniso46]
    type = ACGrGrPoly
    variable = gr46
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr47 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr46]
    type = ACInterface
    variable = gr46
    mob_name = L
    kappa_name = kappa
  [../]

  [./time47]
    type = TimeDerivative
    variable = gr47
  [../]
  [./aniso47]
    type = ACGrGrPoly
    variable = gr47
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr48 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr47]
    type = ACInterface
    variable = gr47
    mob_name = L
    kappa_name = kappa
  [../]

  [./time48]
    type = TimeDerivative
    variable = gr48
  [../]
  [./aniso48]
    type = ACGrGrPoly
    variable = gr48
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr49 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr48]
    type = ACInterface
    variable = gr48
    mob_name = L
    kappa_name = kappa
  [../]

  [./time49]
    type = TimeDerivative
    variable = gr49
  [../]
  [./aniso49]
    type = ACGrGrPoly
    variable = gr49
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33 gr34 gr35 gr36 gr37 gr38 gr39 gr40 gr41 gr42 gr43 gr44 gr45 gr46 gr47 gr48 gr50 gr51 gr52 gr53 gr54 gr55 gr56 gr57 gr58 gr59 gr60 gr61 gr62 gr63 gr64 gr65 gr66 gr67 gr68 gr69 gr70 gr71 gr72 gr73 gr74 gr75 gr76 gr77 gr78 gr79 gr80 gr81 gr82 gr83 gr84 gr85 gr86 gr87 gr88 gr89 gr90 gr91 gr92 gr93 gr94 gr95 gr96 gr97 gr98 gr99'
    mob_name = L
  [../]
  [./barr49]
    type = ACInterface
    variable = gr49
    mob_name = L
    kappa_name = kappa
  [../]

  [./time50]
    type = TimeDerivative
    variable = gr50
  [../]
  [./aniso50]
    type = ACGrGrPoly
    variable = gr50
    v = 'gr0 gr1 gr2 gr3 gr4 gr5 gr6 gr7 gr8 gr9 gr10 gr11 gr12 gr13 gr14 gr15 gr16 gr17 gr18 gr19 gr20 gr21 gr22 gr23 gr24 gr25 gr26 gr27 gr28 gr29 gr30 gr31 gr32 gr33