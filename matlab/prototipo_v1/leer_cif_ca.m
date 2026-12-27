function proteina = leer_cif_ca(ruta_cif, max_residuos, cadenas_permitidas)
% Lee un archivo .cif (PDBx/mmCIF) y extrae átomos CA (carbonos alfa)
% normalizados al contrato 'proteina'.

    if nargin < 2 || isempty(max_residuos)
        max_residuos = 0;
    end
    if nargin < 3
        cadenas_permitidas = strings(0, 1);
    else
        cadenas_permitidas = string(cadenas_permitidas);
    end

    ruta_str = string(ruta_cif);
    assert(strlength(ruta_str) > 0 && isfile(ruta_str), ...
        "No se encontró el archivo CIF: %s", ruta_str);

    fid = fopen(ruta_str, "r");
    assert(fid ~= -1, "No se pudo abrir el archivo CIF: %s", ruta_str);
    cleanup = onCleanup(@() fclose(fid)); %#ok<NASGU>

    en_loop = false;
    cols = strings(0, 1);
    leyendo_datos = false;

    cap = 2048;
    coords   = zeros(cap, 3);
    chain_id = strings(cap, 1);
    res_seq  = zeros(cap, 1);
    res_name = strings(cap, 1);
    bfactor  = nan(cap, 1);
    n = 0;

    idx_group = 0; idx_atom_label = 0; idx_atom_auth = 0;
    idx_comp_id = 0; idx_chain_auth = 0; idx_chain_lbl = 0;
    idx_seq_auth = 0; idx_seq_lbl = 0;
    idx_x = 0; idx_y = 0; idx_z = 0; idx_b = 0; idx_alt = 0; idx_model = 0;
    modelo_objetivo = "";

    while ~feof(fid)
        linea = fgetl(fid);
        if ~ischar(linea)
            continue;
        end
        s = strtrim(linea);
        if strlength(s) == 0 || startsWith(s, "#")
            continue;
        end

        if ~leyendo_datos
            if strcmp(s, "loop_")
                en_loop = true;
                cols = strings(0, 1);
                continue;
            end
            if en_loop && startsWith(s, "_atom_site.")
                cols(end+1, 1) = string(s); %#ok<AGROW>
                continue;
            end
            if en_loop && numel(cols) > 0 && ~startsWith(s, "_")
                idx_group      = buscar_col(cols, "_atom_site.group_PDB");
                idx_atom_label = buscar_col(cols, "_atom_site.label_atom_id");
                idx_atom_auth  = buscar_col(cols, "_atom_site.auth_atom_id");
                idx_comp_id    = buscar_col(cols, "_atom_site.label_comp_id");
                idx_chain_auth = buscar_col(cols, "_atom_site.auth_asym_id");
                idx_chain_lbl  = buscar_col(cols, "_atom_site.label_asym_id");
                idx_seq_auth   = buscar_col(cols, "_atom_site.auth_seq_id");
                idx_seq_lbl    = buscar_col(cols, "_atom_site.label_seq_id");
                idx_x          = buscar_col(cols, "_atom_site.Cartn_x");
                idx_y          = buscar_col(cols, "_atom_site.Cartn_y");
                idx_z          = buscar_col(cols, "_atom_site.Cartn_z");
                idx_b          = buscar_col(cols, "_atom_site.B_iso_or_equiv");
                idx_alt        = buscar_col(cols, "_atom_site.label_alt_id");
                idx_model      = buscar_col(cols, "_atom_site.pdbx_PDB_model_num");

                assert(all([idx_group, idx_x, idx_y, idx_z] > 0) && ...
                       (idx_atom_label > 0 || idx_atom_auth > 0), ...
                    "Cabecera _atom_site incompleta en %s.", ruta_str);

                leyendo_datos = true;
            else
                continue;
            end
        end

        if startsWith(s, "loop_") || startsWith(s, "_")
            break;
        end

        toks = tokenizar_cif(s);
        if numel(toks) < max([idx_group, idx_x, idx_y, idx_z]) || toks(idx_group) ~= "ATOM"
            continue;
        end

        if idx_model > 0
            m_actual = toks(idx_model);
            if modelo_objetivo == ""
                modelo_objetivo = m_actual;
            elseif m_actual ~= modelo_objetivo
                break;
            end
        end

        atomo = "";
        if idx_atom_label > 0, atomo = toks(idx_atom_label); end
        if atomo == "" && idx_atom_auth > 0, atomo = toks(idx_atom_auth); end
        if atomo ~= "CA"
            continue;
        end

        if idx_alt > 0
            alt = toks(idx_alt);
            if ~(alt == "." || alt == "?" || alt == "" || alt == "A")
                continue;
            end
        end

        cadena = "";
        if idx_chain_auth > 0, cadena = toks(idx_chain_auth); end
        if (cadena == "" || cadena == ".") && idx_chain_lbl > 0
            cadena = toks(idx_chain_lbl);
        end
        if ~isempty(cadenas_permitidas) && ~any(cadena == cadenas_permitidas)
            continue;
        end

        x = str2double(toks(idx_x));
        y = str2double(toks(idx_y));
        z = str2double(toks(idx_z));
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
        chain_id(n, 1) = cadena;

        seq_txt = "";
        if idx_seq_auth > 0, seq_txt = toks(idx_seq_auth); end
        if (seq_txt == "" || seq_txt == ".") && idx_seq_lbl > 0
            seq_txt = toks(idx_seq_lbl);
        end
        res_seq(n, 1) = str2double(seq_txt);

        if idx_comp_id > 0
            res_name(n, 1) = toks(idx_comp_id);
        end

        if idx_b > 0
            b = str2double(toks(idx_b));
            if isfinite(b)
                bfactor(n, 1) = b;
            end
        end

        if max_residuos > 0 && n >= max_residuos
            break;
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
        "origen",     "cif", ...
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

function idx = buscar_col(cols, nombre)
    pos = find(cols == nombre, 1, "first");
    idx = 0;
    if ~isempty(pos)
        idx = pos;
    end
end

function toks = tokenizar_cif(linea)
    chars = char(linea);
    n = numel(chars);
    lista = strings(0, 1);
    i = 1;
    while i <= n
        while i <= n && isspace(chars(i))
            i = i + 1;
        end
        if i > n, break; end
        q = chars(i);
        if q == '''' || q == '"'
            i = i + 1;
            ini = i;
            while i <= n && chars(i) ~= q
                i = i + 1;
            end
            lista(end+1, 1) = string(chars(ini:min(i-1, n))); %#ok<AGROW>
            i = i + 1;
        else
            ini = i;
            while i <= n && ~isspace(chars(i))
                i = i + 1;
            end
            lista(end+1, 1) = string(chars(ini:i-1)); %#ok<AGROW>
        end
    end
    toks = lista;
end