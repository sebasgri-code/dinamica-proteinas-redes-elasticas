function proteina = obtener_VIH1(cfg)
% Obtiene y normaliza una lectura de 3J3Q (cápside VIH-1) desde mmCIF.

    carpeta = fullfile(pwd, "datos");
    max_res = 2000;
    if nargin >= 1 && isstruct(cfg) && isfield(cfg, "max_residuos") && ~isempty(cfg.max_residuos)
        max_res = cfg.max_residuos;
    end

    ruta_cif = asegurar_3j3q_cif(carpeta);
    proteina = leer_cif_ca(ruta_cif, max_res);
    proteina.origen = "hpc";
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
        catch
            url_cif = "https://files.rcsb.org/download/" + codigo + ".cif";
            websave(destino_cif, url_cif);
            return;
        end
    end

    archivos = gunzip(destino_gz, carpeta);
    if ~isempty(archivos)
        destino_cif = string(archivos{1});
    end
end