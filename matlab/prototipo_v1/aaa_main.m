clear; clc;

cfg = struct();

% "adenilato_quinasa" o "VIH1"
%cfg.origen = "adenilato_quinasa";

% Solo aplica en "VIH1" (0 = sin tope)
cfg.origen = "VIH1";
cfg.max_residuos = 2000;


proteinas = cargar_proteina(cfg);
disp(proteinas);