# Diario de Uso de IA Generativa — Proyecto MPICAP

Registro transparente y crítico de cada uso relevante de herramientas de IA generativa (15 % de la rúbrica del proyecto). Para cada entrada se documentan los **4 campos obligatorios**: *Objetivo, Respuesta, Decisión y Errores/limitaciones detectadas*.

---

## Entrada 01 — 17/12/2026 — Evaluación del tema inicial (PME) y definición de la propuesta (GNM/ANM)
- **Responsable / Miembro:** Sebastián
- **Herramienta de IA:** Antigravity (asistente IA)
- **01. Objetivo y pregunta realizada:** Evaluar si el tema inicial (*Simulación de Dinámica Molecular de proteínas con Particle Mesh Ewald - PME*) era adecuado para MPICAP según `MPICAP_Presentacion_2026-27_1.pptx`, proponer alternativas alineadas con el temario y contrastarlas con las propuestas del equipo.
- **02. Respuesta o código generado:** Análisis crítico señalando que PME se basa en FFT 3D e integración temporal (sin $Ax=b$ ni $Ax=\lambda x$ ni PETSc/SLEPc) y propuesta de alternativas, destacando el Análisis de Modos Normales con Modelos de Red Elástica (GNM/ANM) junto con referencias JCR verificadas (Atilgan et al. 2001, Bahar et al. 1997, Hernández, Román & Vidal 2005).
- **03. Decisión (qué se acepta o modifica y por qué):** Se acepta descartar PME y unificar la propuesta de redes elásticas (GNM/ANM) con el documento y prototipo previo de Alejandro, incorporando las referencias JCR exigidas en clase.
- **04. Errores, limitaciones o imprecisiones detectadas:** Las estimaciones de memoria de la cápside completa (`3J3Q`) siguen siendo extrapolaciones que deberán validarse experimentalmente en el clúster; asimismo, todas las citas JCR deben contrastarse directamente con los PDF originales antes de la memoria final.

---

## Plantilla para nuevas entradas

### Entrada XX — DD/MM/AAAA — Título breve
- **Responsable / Miembro:**
- **Herramienta de IA:**
- **01. Objetivo y pregunta realizada:**
- **02. Respuesta o código generado:**
- **03. Decisión (qué se acepta o modifica y por qué):**
- **04. Errores, limitaciones o imprecisiones detectadas:**
