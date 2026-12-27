clear; clc;

cfg = struct();
cfg.origen = "demo";          % "demo" (4AKE/1AKE) o "hpc" (3J3Q)

% cfg.origen = "hpc"
% cfg.max_residuos = 2000;      % Solo aplica en "hpc" (0 = sin tope)



proteinas = cargar_proteina(cfg);
disp(proteinas);