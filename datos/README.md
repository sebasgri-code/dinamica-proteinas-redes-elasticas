# Datos de estructuras proteicas (PDB / AlphaFold)

Los ficheros de estructuras (`.pdb`, `.cif`, `.gz`, `.mat`) **no se versionan en Git** (están excluidos en `.gitignore`). Colocar aquí las descargas locales o scripts de descarga reproducible.

## Estructuras de referencia del proyecto
- **`4AKE`** (Adenilato quinasa abierta, 214 residuos) — validación de factores *B* y modos lentos.
- **`1AKE`** (Adenilato quinasa cerrada, 214 residuos) — validación del solapamiento con el cierre real (7,1 Å).
- **`3J3Q`** (Cápside del VIH-1, 1.356 cadenas, 313.236 residuos, 939.708 filas ANM) — pruebas de escalado HPC.

## Fuentes públicas
- RCSB Protein Data Bank: https://www.rcsb.org/
- Bucket público PDB en AWS S3: `pdbsnapshots` (`us-west-2`, sin cuenta).
- AlphaFold DB (EBI): https://www.alphafold.ebi.ac.uk/download *(recordar filtrar residuos con pLDDT < 70 si se utiliza)*.
