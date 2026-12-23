# Versión simplificada en MATLAB

Esta carpeta contiene el prototipo funcional y comentado en MATLAB para GNM y ANM dispersos.

## Módulos previstos
- `cargar_coordenadas_ca.m`: lectura de coordenadas $C_\alpha$ (y factores *B*) exportadas desde PDB.
- `construir_gnm.m`: construcción dispersa (`sparse`) de la matriz de Kirchhoff $\Gamma \in \mathbb{R}^{N \times N}$.
- `construir_anm.m`: construcción dispersa (`sparse`) de la matriz Hessiana $H \in \mathbb{R}^{3N \times 3N}$.
- `resolver_modos.m`: comparativa `eig` (denso) frente a `eigs` (disperso con *shift-and-invert* $\sigma < 0$), estudio de condicionamiento y reordenamientos `symrcm` / `symamd`.
- `validar_proteina.m`: correlación con factores *B* experimentales y solapamiento con transiciones reales (`4AKE` $\rightarrow$ `1AKE`).
