function proteina = leer_pdb_ca(ruta_pdb)
% Lee un archivo .pdb y extrae únicamente los átomos CA (carbonos alfa)
% normalizados al contrato 'proteina'.

    ruta_str = string(ruta_pdb);
    assert(strlength(ruta_str) > 0 && isfile(ruta_str), ...
        "No se encontró el archivo PDB: %s", ruta_str);

    fid = fopen(ruta_str, "r");
    assert(fid ~= -1, "No se pudo abrir el archivo PDB: %s", ruta_str);
    cleanup = onCleanup(@() fclose(fid)); %#ok<NASGU>

    cap = 512;
    coords   = zeros(cap, 3);
    chain_id = strings(cap, 1);
    res_seq  = zeros(cap, 1);
    res_name = strings(cap, 1);
    bfactor  = nan(cap, 1);
    n = 0;

    while ~feof(fid)
        linea = fgetl(fid);
        if ~ischar(linea)
            continue;
        end
    
        rec = strtrim(linea(1:min(6, numel(linea))));
        if strcmp(rec, "ENDMDL")
            break;
        end
        if ~strcmp(rec, "ATOM") || numel(linea) < 54
            continue;
        end
    
        atomo = strtrim(linea(13:16));
        altloc = linea(17);
        if ~strcmp(atomo, "CA") || ~(altloc == ' ' || altloc == 'A')
            continue;
        end
    
        x = str2double(linea(31:38));
        y = str2double(linea(39:46));
        z = str2double(linea(47:54));
        if any(~isfinite([x, y, z]))
            continue;
        end
    
        n = n + 1;
        if n > cap
            cap = cap * 2;
            coords(cap, 3)   = 0; %#ok<AGROW>
            chain_id(cap, 1) = ""; %#ok<AGROW>
            res_seq(cap, 1)  = 0; %#ok<AGROW>
            res_name(cap, 1) = ""; %#ok<AGROW>
            bfactor(cap, 1)  = NaN; %#ok<AGROW>
        end
    
        coords(n, :)   = [x, y, z];
        chain_id(n, 1) = string(strtrim(linea(22)));
        res_seq(n, 1)  = str2double(linea(23:26));
        res_name(n, 1) = string(strtrim(linea(18:20)));
    
        if numel(linea) >= 66
            b = str2double(linea(61:66));
            if isfinite(b)
                bfactor(n, 1) = b;
            end
        end
    end

    assert(n >= 3, "El archivo %s no contiene suficientes átomos CA (n=%d).", ruta_str, n);
    
    coords   = coords(1:n, :);
    chain_id = chain_id(1:n, 1);
    res_seq  = res_seq(1:n, 1);
    res_name = res_name(1:n, 1);
    bfactor  = bfactor(1:n, 1);
    
    [~, id_pdb, ~] = fileparts(ruta_str);

    proteina = struct( ...
        "id_pdb",     upper(id_pdb), ...
        "origen",     "pdb", ...
        "archivo",    ruta_str, ...
        "coords",     coords, ...
        "n_residuos", n, ...
        "chain_id",   chain_id, ...
        "res_seq",    res_seq, ...
        "res_name",   res_name, ...
        "bfactor",    bfactor, ...
        "plddt",      [] ...
        );
end