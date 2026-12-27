function proteinas = cargar_proteina(cfg)
% Despachador principal del Prototipo V1.
% Delega la obtención a funciones específicas por caso y valida el contrato.

    assert(isstruct(cfg) && isfield(cfg, "origen"), ...
        "cfg debe ser un struct con el campo 'origen'.");
    
    modo = string(cfg.origen);
    
    switch modo
        case "demo"
            proteinas = obtener_adenilato_quinasa(cfg);
        case "hpc"
            proteinas = obtener_VIH1(cfg);
        otherwise
            error("Origen no soportado: %s", modo);
    end
    
    for k = 1:numel(proteinas)
        validar_contrato_proteina(proteinas(k));
    end
end