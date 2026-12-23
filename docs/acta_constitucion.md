# Acta de Constitución y Plan de Trabajo — Proyecto MPICAP

**Asignatura:** 34573 · MPICAP (MUCNAP · UPV · Curso 2026–2027)  
**Título del proyecto:** Dinámica de Proteínas a Gran Escala mediante Modelos de Red Elástica (GNM / ANM)  
**Fecha de constitución:** 23/12/2026  

---

## 1. Integrantes del equipo

| Nombre completo | Correo UPV | Usuario Git |
| :--- | :--- | :--- |
| *(Completar miembro 1)* | | |
| *(Completar miembro 2)* | | |
| *(Completar miembro 3)* | | |
| *(Completar miembro 4)* | | |

---

## 2. Rotación de roles por fase

| Fase | Fechas previstas | Coordinador/a | Revisor/a técnico/a | Responsable de IA | Comunicador/a |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **1. Exploración** | 18 – 23 dic. 2026 | | | | |
| **2. Prototipo MATLAB** | 24 dic. – 6 ene. 2027 | | | | |
| **3. Desarrollo HPC (SLEPc)** | 7 – 18 ene. 2027 | | | | |
| **4. Crítica y cierre** | 19 – 27 ene. 2027 | | | | |

---

## 3. Alcance y niveles de ambición

- **Nivel mínimo (asegurado):** Implementación funcional y comentada en MATLAB de GNM y ANM dispersos, análisis UD1–UD3 (condicionamiento con $\sigma < 0$, patrones `spy`, RCM/AMD) y validación con factores *B* y la transición `4AKE` $\rightarrow$ `1AKE`.
- **Nivel objetivo:** Implementación paralela en **PETSc / SLEPc** (MPI) con *shift-and-invert* y curvas de escalado fuerte/débil sobre subestructuras de `3J3Q` (hasta ~180.000 filas).
- **Nivel de ampliación:** Cápside completa del VIH-1 (`3J3Q`, 939.708 filas) en clúster comparando factorización directa paralela frente a métodos iterativos de Krylov (PCG/LOBPCG).

---

## 4. Normas de funcionamiento del equipo
- **Comunicación:** Canal de Teams del equipo (reuniones grabadas y resumidas en `docs/diario_trabajo.md`).
- **Control de versiones:** Ramas por funcionalidad y revisión previa antes de integrar en `main`.
- **Uso de IA:** Todo uso relevante de IA generativa se registra en `docs/diario_ia.md` con los 4 campos obligatorios (*Objetivo, Respuesta, Decisión, Errores*).
- **Defensa final:** Sesión 10 — **Jueves 28 de enero de 2027**.
