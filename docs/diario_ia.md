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

## Entrada 02 — 28/12/2026 — Planteamiento de las 7 acciones del prototipo ANM

* **Responsable / Miembro:** Miguel
* **Herramienta de IA:** Gemini
* **01. Objetivo y pregunta realizada:** Establecer el panorama de acciones del prototipo (sin código previo) para cubrir desde el contrato de datos (Acción 1) y el filtrado/inyección (Acción 2) hasta el ensamblaje disperso (Acción 3), diagnóstico numérico (Acción 4), modos lentos y validación biológica (Acción 5), pruebas de memoria/escalado y salto a HPC (Acción 6), y guion de defensa (Acción 7).
* **02. Respuesta o código generado:** Plan de acciones acordado para el prototipo:
    * Acción 1 — Contrato de datos de proteína: Definir qué campos mínimos viajan desde la lectura del PDB hasta el cálculo (coordenadas 3D de átomos CA, identificadores, factores B y metadatos), para que el núcleo matemático no dependa del formato de archivo.
    * Acción 2 — Inyección y filtrado desde PDB: Establecer las reglas de lectura (qué líneas se aceptan, cómo tratar conformaciones alternativas y qué validar antes de ensamblar) para poder defender por qué entran esos átomos y no otros.
    * Acción 3 — Ensamblaje disperso (GNM / ANM): Definir cómo se construye la matriz sin formar jamás la matriz densa ni inversas explícitas, explicitando supuestos iniciales del prototipo (como radio de corte y simetría).
    * Acción 4 — Diagnóstico numérico y estructural: Planear qué inspeccionar antes de resolver (patrón spy, densidad, reordenamientos tipo RCM/AMD, singularidad/modos rígidos y efecto del desplazamiento $\sigma < 0$).
    * Acción 5 — Extracción de modos lentos y validación biológica: Acordar cómo pedir los autovalores relevantes, separar los modos nulos/rígidos y contrastar con evidencia real (factores B o comparación conformacional, p. ej. 4AKE frente a 1AKE).
    * Acción 6 — Prueba visible de optimización y salto a HPC: Diseñar una batería comparativa que demuestre con números por qué el prototipo necesita optimización y paralelismo:
        * Memoria: denso vs. disperso (nnz, MB/GB estimados y ahorro porcentual).
        * Estructura/factorización: efecto de reordenar o reutilizar frente a recalcular.
        * Escalado por tamaño (proteínas pequeñas → medianas → subestructuras grandes): tiempo de ensamblaje y resolución, más el hueco explícito donde entra el salto a MPI/PETSc/SLEPc (y el límite práctico de MATLAB en local).
    * Acción 7 — Guion de defensa por bloque: Preparar para cada pieza del prototipo las dos preguntas de reunión: qué define y por qué se hizo así (incluyendo qué queda fuera de V1).
* **03. Decisión (qué se acepta o modifica y por qué):** Se acepta el marco de 7 acciones como hoja de ruta de trabajo y se avanza de forma incremental cerrando primero la capa de datos/lectura antes de abordar el ensamblaje disperso.
* **04. Errores, limitaciones o imprecisiones detectadas:** Las estimaciones de memoria y escalado para estructuras grandes (como `3J3Q`) siguen pendientes de medición experimental en el entorno objetivo.

---

## Entrada 03 — 28/12/2026 — Elaboración de Acciones 1 y 2 (contrato y lectura PDB/mmCIF)

* **Responsable / Miembro:** Miguel
* **Herramienta de IA:** Gemini
* **01. Objetivo y pregunta realizada:** Implementar y depurar la capa de entrada con descarga idempotente, soporte `mmCIF` para `3J3Q` y validación del contrato.
* **02. Respuesta o código generado:** Implementaciones generadas para el prototipo:
* `aaa_main.m`: punto de entrada y configuración de ejecución (`adenilato_quinasa` o `VIH1` con `max_residuos`).
* `cargar_proteina.m`: despachador principal que delega según `cfg.origen` y valida cada estructura devuelta.
* `obtener_adenilato_quinasa.m`: descarga idempotente y carga de la pareja `4AKE` y `1AKE` en formato `.pdb`.
* `obtener_VIH1.m`: descarga idempotente, respaldo `.cif.gz`/`.cif`, descompresión con `gunzip`, guardias de existencia y lectura acotada de `3J3Q`.
* `leer_pdb_ca_2.m` (función `leer_pdb_ca`): lector de columnas fijas `.pdb` filtrado a átomos `CA` (primer modelo y conformación `A`/vacía).
* `leer_cif_ca.m`: lector de bucles `_atom_site` en `.cif` (PDBx/mmCIF) filtrado a `ATOM`/`CA`, primer modelo y `max_residuos`.
* `validar_contrato_proteina.m`: comprobación de campos obligatorios, dimensiones, finitud de `coords` y coherencia de `n_residuos` y `bfactor`.


* **03. Decisión (qué se acepta o modifica y por qué):** Se separa `adenilato_quinasa` (`4AKE`/`1AKE`) y `VIH1` (`3J3Q` acotado) para evitar ramas en `cargar_proteina.m`, se corrige la tipografía a `adenilato_quinasa` y se deja anotado alinear el nombre de `leer_pdb_ca_2.m` y revisar el campo `origen`.
* **04. Errores, limitaciones o imprecisiones detectadas:** El intento inicial de descargar `3J3Q.pdb` devolvió `404 Not Found`, y pasar `3J3Q.cif` a `leer_pdb_ca` arrojó `n=0` átomos CA; en MATLAB Drive se mantiene el tope por defecto de `2000` residuos.

---

## Plantilla para nuevas entradas

### Entrada XX — DD/MM/AAAA — Título breve
- **Responsable / Miembro:**
- **Herramienta de IA:**
- **01. Objetivo y pregunta realizada:**
- **02. Respuesta o código generado:**
- **03. Decisión (qué se acepta o modifica y por qué):**
- **04. Errores, limitaciones o imprecisiones detectadas:**
