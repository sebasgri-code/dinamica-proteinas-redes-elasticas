function proteina = obtener_VIH1(cfg)
% Obtiene y normaliza una lectura de 3J3Q (cápside VIH-1) desde mmCIF.

    carpeta = fullfile(pwd, "datos");
    max_res = 2000;
    if nargin >= 1 && isstruct(cfg) && isfield(cfg, "max_residuos") && ~isempty(cfg.max_residuos)
        max_res = cfg.max_residuos;
    end

    ruta_cif = asegurar_3j3q_cif(carpeta);
    proteina = leer_cif_ca(ruta_cif, max_res);
end

function destino_cif = asegurar_3j3q_cif(carpeta)
    if ~isfolder(carpeta)
        mkdir(carpeta);
    end

    codigo = "3J3Q";
    destino_cif = fullfile(carpeta, codigo + ".cif");
    if isfile(destino_cif)
        return;
    end

    destino_gz = fullfile(carpeta, codigo + ".cif.gz");
    if ~isfile(destino_gz)
        url_gz = "https://files.rcsb.org/download/" + codigo + ".cif.gz";
        try
            websave(destino_gz, url_gz);
        catch err_gz
            url_cif = "https://files.rcsb.org/download/" + codigo + ".cif";
            try
                websave(destino_cif, url_cif);
                assert(isfile(destino_cif), ...
                    "No se pudo descargar %s.cif desde RCSB.", codigo);
                return;
            catch err_cif
                error("Fallo al descargar 3J3Q (.cif.gz: %s | .cif: %s)", ...
                    err_gz.message, err_cif.message);
            end
        end
    end

    assert(isfile(destino_gz), "No se encontró el archivo comprimido %s.", destino_gz);
    
    try
        archivos = gunzip(destino_gz, carpeta);
    catch err_unzip
        error("Error al descomprimir %s: %s", destino_gz, err_unzip.message);
    end

    if ~isempty(archivos)
        destino_cif = string(archivos{1});
    end

    assert(isfile(destino_cif), ...
        "La descompresión no generó el archivo esperado: %s", destino_cif);
end