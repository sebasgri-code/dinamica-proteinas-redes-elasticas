function proteinas = obtener_adenilato_quinasa(~)
% Obtiene y normaliza la pareja de adenilato quinasa (4AKE abierta, 1AKE cerrada).
    
    carpeta = fullfile(pwd, "datos");
    codigos = ["4AKE", "1AKE"];
    
    for k = 1:numel(codigos)
        ruta_pdb = asegurar_pdb_local(codigos(k), carpeta);
        p = leer_pdb_ca(ruta_pdb);
        p.origen = "demo";
    
        if k == 1
            proteinas = p;
        else
            proteinas(k, 1) = p;
        end
    end
end

function destino = asegurar_pdb_local(codigo, carpeta)
    if ~isfolder(carpeta)
        mkdir(carpeta);
    end
    
    codigo = upper(strtrim(string(codigo)));
    destino = fullfile(carpeta, codigo + ".pdb");
    
    if ~isfile(destino)
        url = "https://files.rcsb.org/download/" + codigo + ".pdb";
        websave(destino, url);
    end
end