# Acta de Constitución y Plan de Trabajo — Proyecto MPICAP

**Asignatura:** 34573 · MPICAP (MUCNAP · UPV · Curso 2026–2027)  
**Título del proyecto:** Dinámica de Proteínas a Gran Escala mediante Modelos de Red Elástica (GNM / ANM)  
**Fecha de constitución:** 23/12/2026  

---

## 1. Integrantes del equipo

| Nombre completo | Correo UPV | Usuario de GitHub |
| :--- | :--- | :--- |
| Juan Sebastián Grisanti Jiménez | jsgrijim@upv.edu.es | [@sebasgri-code](https://github.com/sebasgri-code) |
| Miguel Castañeda Vásquez | macasvas@upv.edu.es | [@miguelCastanedaV](https://github.com/miguelCastanedaV) |
| Alejandro Orozco Hurtado | aorohur@upv.edu.es | [@alejandro1403](https://github.com/alejandro1403) |
| Giovanni Corrales Cuellar | gcorcue@upv.edu.es | [@giova0929](https://github.com/giova0929) |

---

## 2. Rotación de roles por fase

### 2.1. Roles ejercidos en la fase 1 (Exploración)

| Reunión | Coordinador | Revisor técnico | Responsable de IA | Comunicador |
| :--- | :--- | :--- | :--- | :--- |
| **Reunión 1** (presencial, 17/12/2026) | Sebastián | Miguel | Giovanni | Alejandro |
| **Reunión 2** (Teams, 23/12/2026) | Miguel | Sebastián | Giovanni | Alejandro |

### 2.2. Rotación prevista para las fases 2 a 4

*Propuesta pendiente de acuerdo del equipo.*

| Fase | Fechas previstas | Coordinador | Revisor técnico | Responsable de IA | Comunicador |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **2. Prototipo MATLAB** | 24 dic. 2026 – 6 ene. 2027 | Alejandro | Sebastián | Miguel | Giovanni |
| **3. Desarrollo HPC (SLEPc)** | 7 – 18 ene. 2027 | Giovanni | Alejandro | Sebastián | Miguel |
| **4. Crítica y cierre** | 19 – 27 ene. 2027 | Miguel | Giovanni | Alejandro | Sebastián |

Con esta rotación, cada integrante ejerce los cuatro roles al menos una vez a lo largo del proyecto.

---

## 3. Alcance y niveles de ambición

- **Nivel mínimo (asegurado):** Implementación funcional y comentada en MATLAB de GNM y ANM dispersos, análisis UD1–UD3 (condicionamiento con $\sigma < 0$, patrones `spy`, RCM/AMD) y validación con factores *B* y la transición `4AKE` $\rightarrow$ `1AKE`.
- **Nivel objetivo:** Implementación paralela en **PETSc / SLEPc** (MPI) con *shift-and-invert* y curvas de escalado fuerte/débil sobre subestructuras de `3J3Q` (hasta ~180.000 filas).
- **Nivel de ampliación:** Cápside completa del VIH-1 (`3J3Q`, 939.708 filas) en clúster comparando factorización directa paralela frente a métodos iterativos de Krylov (PCG/LOBPCG).

---

## 4. Plan de trabajo

### 4.1. Fases, hitos y entregables

| Fase | Fechas | Hitos | Entregable |
| :--- | :--- | :--- | :--- |
| **1. Exploración** | 18 – 23 dic. 2026 | Tema aprobado, acta de constitución, selección de estructuras del PDB y preparación de PETSc/SLEPc | Propuesta, acta y estructura del repositorio |
| **2. Prototipo MATLAB** | 24 dic. 2026 – 6 ene. 2027 | GNM y ANM dispersos, estudio de $\sigma$ y de RCM/AMD, validación con `4AKE`/`1AKE` y factores *B* | Programa MATLAB funcional y comentado (6 ene.) |
| **3. Desarrollo HPC (SLEPc)** | 7 – 18 ene. 2027 | Implementación MPI con *shift-and-invert*, comparativa de método directo frente a PCG y pruebas de escalado | Código paralelo en `hpc/` y curvas de escalado en `resultados/` |
| **4. Crítica y cierre** | 19 – 27 ene. 2027 | Refinamiento tras la UD5 (21 ene.) y revisión final | Memoria técnica, diarios de trabajo y de IA, y presentación |
| **Defensa** | 28 ene. 2027 | Sesión 10 | Exposición oral del equipo |

### 4.2. Tareas y responsables

Estado a 31/12/2026.

| Tarea | Responsable | Ubicación | Estado |
| :--- | :--- | :--- | :--- |
| Acta de constitución y plan de trabajo | Giovanni | `docs/acta_constitucion.md` | En revisión por el equipo |
| Programa MATLAB funcional, limpio y comentado, enlazado desde el `README.md` | Miguel | `matlab/` | En curso (rama `feature/prototipo-matlab`) |
| Formato de reuniones y registro de las dos realizadas | Sebastián | `docs/diario_trabajo.md` | Pendiente de integrar (rama `bitacora-reuniones1y2`) |
| Formato y seguimiento del diario de IA | Alejandro | `docs/diario_ia.md` | En curso |
| Estrategia y código HPC (PETSc/SLEPc) | Por asignar | `hpc/` | Sin empezar; depende del prototipo MATLAB |
| Memoria técnica | Por asignar | `docs/memoria/` | Sin empezar |
| Presentación y defensa | Por asignar | `presentacion/` | Sin empezar |

**Próxima reunión:** 7 de enero de 2027, pendiente de confirmar con el profesor.

### 4.3. Riesgos y mitigación

| Riesgo | Mitigación |
| :--- | :--- |
| SLEPc se necesita antes de verlo en clase (UD5, 21 ene.) | Adelantar la instalación y partir de los ejemplos oficiales o de `slepc4py`; la versión MATLAB asegura el nivel mínimo |
| Los 6 modos rígidos hacen singular la matriz ANM | Desplazamiento $\sigma < 0$, con el que $H - \sigma I$ es definida positiva |
| La cápside completa (`3J3Q`) no cabe en memoria local | Documentar el límite en local y resolverla en clúster o con métodos iterativos (PCG/LOBPCG) |
| Disponibilidad de un clúster con PETSc/SLEPc | Consultarla con el profesor; si no lo hay, limitar el escalado a subestructuras de `3J3Q` |
| En AlphaFold la columna del factor *B* contiene la confianza pLDDT | Validar solo con estructuras experimentales del PDB; si se usa AlphaFold, descartar residuos con pLDDT < 70 |

---

## 5. Normas de funcionamiento del equipo
- **Comunicación:** Canal de Teams del equipo (reuniones grabadas y resumidas en `docs/diario_trabajo.md`).
- **Control de versiones:** Ramas por funcionalidad y revisión previa antes de integrar en `main`.
- **Uso de IA:** Todo uso relevante de IA generativa se registra en `docs/diario_ia.md` con los 4 campos obligatorios (*Objetivo, Respuesta, Decisión, Errores*).
- **Defensa final:** Sesión 10 — **Jueves 28 de enero de 2027**.
