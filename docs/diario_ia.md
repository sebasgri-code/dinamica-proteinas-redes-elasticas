# Diario de Uso de IA Generativa — Proyecto MPICAP

Registro transparente y crítico de cada uso relevante de herramientas de IA generativa (15 % de la rúbrica del proyecto). Para cada entrada se documentan los **4 campos obligatorios**: *Objetivo, Respuesta, Decisión y Errores/limitaciones detectadas*.

---

## Entrada 01 — 17/12/2026 — Evaluación del tema inicial (PME) y definición de la propuesta (GNM/ANM)
- **Responsable / Miembro:** Juan Sebastián Grisanti Jiménez
- **Herramienta de IA:** Antigravity (asistente IA)
- **01. Objetivo y pregunta realizada:** Evaluar si el tema inicial (*Simulación de Dinámica Molecular de proteínas con Particle Mesh Ewald - PME*) era adecuado para MPICAP según `MPICAP_Presentacion_2026-27_1.pptx`, proponer alternativas alineadas con el temario y contrastarlas con las propuestas del equipo.
- **02. Respuesta o código generado:** Análisis crítico señalando que PME se basa en FFT 3D e integración temporal (sin $Ax=b$ ni $Ax=\lambda x$ ni PETSc/SLEPc) y propuesta de alternativas, destacando el Análisis de Modos Normales con Modelos de Red Elástica (GNM/ANM) junto con referencias JCR verificadas (Atilgan et al. 2001, Bahar et al. 1997, Hernández, Román & Vidal 2005).
- **03. Decisión (qué se acepta o modifica y por qué):** Se acepta descartar PME y unificar la propuesta de redes elásticas (GNM/ANM) con el documento y prototipo previo de Alejandro, incorporando las referencias JCR exigidas en clase.
- **04. Errores, limitaciones o imprecisiones detectadas:** Las estimaciones de memoria de la cápside completa (`3J3Q`) son extrapolaciones que deberán validarse experimentalmente en el clúster; asimismo, todas las citas JCR deben contrastarse directamente con los artículos originales antes de la memoria final.

---

## Entrada 02 — 17/12/2026 — Elaboración de «Propuesta de proyecto MPICAP: dinámica de proteínas con redes elásticas» y prototipo de viabilidad
- **Responsable / Miembro:** Alejandro Orozco Hurtado (revisado por el equipo en la Reunión 1 presencial)
- **Herramienta de IA:** Asistente de IA generativa
- **01. Objetivo y pregunta realizada:** Estructurar la propuesta técnica de *Dinámica de proteínas con redes elásticas (GNM / ANM)* alineada con UD1–UD5 de MPICAP (y su posible extensión voluntaria en la nube) y construir un prototipo rápido en Python (~130 líneas con NumPy, SciPy y `gemmi`) para comprobar la viabilidad computacional y biológica con estructuras reales del PDB antes de presentar el tema al profesor.
- **02. Respuesta o código generado:** Documento de propuesta con matriz de alineación UD1–UD5, análisis de riesgos y calendario, además del prototipo en Python que calcula modos lentos de GNM/ANM y mide validación con la adenilato quinasa (`4AKE`/`1AKE`: 6 autovalores nulos, correlación 0,81 con factores *B*, solapamiento 0,80 en el modo más lento) y escalado con subestructuras de la cápside del VIH-1 (`3J3Q`, hasta 177.408 filas en local).
- **03. Decisión (qué se acepta o modifica y por qué):** Se acepta el enfoque técnico y los resultados del prototipo como prueba de concepto para avalar el tema con el Prof. Dr. Vicent Vidal. El código final entregable se implementará y verificará desde cero en **MATLAB** (versión simplificada) y en **PETSc / SLEPc** (versión paralela HPC), y se complementan las fuentes con artículos verificados en **JCR**.
- **04. Errores, limitaciones o imprecisiones detectadas:** (a) El prototipo usa SciPy secuencial y no PETSc/SLEPc en paralelo; (b) la fila de la cápside completa (`3J3Q`, 939.708 filas, ~50 GB estimados) es una extrapolación pendiente de confirmación en máquina grande/clúster; (c) en AlphaFold la columna de factores *B* almacena confianza `pLDDT` y no fluctuaciones experimentales, por lo que no sirve para validación y requiere filtrar residuos con `pLDDT < 70`.

---

## Plantilla para nuevas entradas

### Entrada XX — DD/MM/AAAA — Título breve
- **Responsable / Miembro:**
- **Herramienta de IA:**
- **01. Objetivo y pregunta realizada:**
- **02. Respuesta o código generado:**
- **03. Decisión (qué se acepta o modifica y por qué):**
- **04. Errores, limitaciones o imprecisiones detectadas:**
