# Dinámica de Proteínas a Gran Escala mediante Modelos de Red Elástica (GNM / ANM)

Proyecto en equipo de la asignatura **Modelado y resolución de problemas en ingeniería mediante computación de altas prestaciones (34573 · MPICAP)** — Máster Universitario en Computación en la Nube y de Altas Prestaciones (MUCNAP · UPV), Curso 2026–2027.

## Objetivo
Predecir los movimientos funcionales colectivos de complejos proteicos reales del *Protein Data Bank* (PDB) resolviendo de forma eficiente y escalable el problema de valores propios dispersos en el extremo inferior del espectro:

$$H u_k = \lambda_k u_k \quad \Longrightarrow \quad (H - \sigma I)^{-1} u_k = \theta_k u_k \quad (\sigma < 0)$$

- **Versión simplificada (`matlab/`):** Implementación de GNM ($N \times N$) y ANM ($3N \times 3N$) en formato disperso, análisis de condicionamiento y relleno (*fill-in*), reordenamientos RCM/AMD y validación experimental frente a factores *B* y transiciones reales (`4AKE` abierta $\rightarrow$ `1AKE` cerrada).
- **Versión de Altas Prestaciones (`hpc/`):** Resolución paralela con **PETSc 3.21** y **SLEPc 3.21.1** (MPI), transformación espectral *shift-and-invert*, comparativa de factorización directa paralela frente a métodos iterativos de Krylov (PCG/AMG, LOBPCG) y pruebas de escalabilidad fuerte/débil (p. ej., cápside del VIH-1 `3J3Q`).

## Estructura del repositorio

```text
mpicap-redes-elasticas/
├── README.md                  # Descripción general y guía rápida
├── .gitignore                 # Exclusión de binarios, datasets pesados y temporales
├── docs/
│   ├── acta_constitucion.md   # Fase 1: equipo, roles rotativos, hitos y normas
│   ├── diario_trabajo.md      # Registro de sesiones, roles activos y reuniones Teams
│   ├── diario_ia.md           # Diario crítico de uso de IA generativa (15 % rúbrica)
│   └── memoria/               # Memoria técnica final
├── matlab/                    # Prototipo simplificado, scripts de validación y figuras
├── hpc/                       # Código paralelo en PETSc / SLEPc (C / slepc4py)
├── datos/                     # Instrucciones/scripts para descargar estructuras PDB (no versionar datos pesados)
├── resultados/                # Tablas de métricas, escalado y gráficas reproducibles
└── presentacion/              # Diapositivas y material para la defensa (28 ene. 2027)
```

## Flujo de trabajo en Git (recomendado)
1. Mantener `main` siempre estable y funcional.
2. Trabajar en ramas por tarea o módulo (p. ej., `feat/matlab-anm`, `feat/slepc-mpi`, `docs/memoria`).
3. El **Revisor/a técnico/a** de la fase revisa los cambios antes de integrarlos en `main`.
4. Registrar cada sesión en `docs/diario_trabajo.md` y cada uso relevante de IA en `docs/diario_ia.md`.

## Referencias principales (JCR)
- Atilgan, A. R. et al. (2001). *Anisotropy of fluctuation dynamics of proteins with an elastic network model*. **Biophysical Journal**, 80(1), 505–515.
- Bahar, I., Atilgan, A. R., & Erman, B. (1997). *Direct evaluation of thermal fluctuations in proteins using a single-parameter harmonic potential*. **Folding & Design**, 2(3), 173–181.
- Hernández, V., Román, J. E., & Vidal, V. (2005). *SLEPc: A scalable and flexible toolkit for the solution of eigenvalue problems*. **ACM Trans. Math. Software**, 31(3), 351–362.
