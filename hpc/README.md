# Versión de Altas Prestaciones (PETSc 3.21 / SLEPc 3.21.1)

Esta carpeta contiene la implementación paralela en MPI usando **PETSc** y **SLEPc** (en C o `slepc4py`) para resolver $H u_k = \lambda_k u_k$ en complejos macromoleculares de gran escala.

## Experimentos previstos
- Resolución paralela distribuida (CSR paralelo) con `EPSKRYLOVSCHUR` + `STSINVERT` ($\sigma < 0$).
- Comparativa de *solvers* internos: factorización directa (Cholesky paralelo) frente a iterativos de Krylov (`KSPCG` + `PCGAMG` / `EPSLOBPCG`).
- Escalabilidad fuerte y débil variando el número de procesos MPI sobre subestructuras de `3J3Q` (cápside del VIH-1).
