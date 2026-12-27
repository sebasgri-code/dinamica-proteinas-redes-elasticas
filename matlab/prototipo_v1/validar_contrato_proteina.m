function validar_contrato_proteina(proteina)
    assert(isstruct(proteina), "El contrato debe ser un struct.");
    campos = ["id_pdb", "origen", "archivo", "coords", "n_residuos", ...
        "chain_id", "res_seq", "res_name", "bfactor", "plddt"];

    for c = campos
        assert(isfield(proteina, c), "Falta el campo obligatorio: %s", c);
    end

    coords = proteina.coords;
    assert(isnumeric(coords) && ismatrix(coords) && size(coords, 2) == 3, ...
        "coords debe ser una matriz N x 3.");
    assert(all(isfinite(coords(:))), "coords contiene NaN o Inf.");
    
    N = size(coords, 1);
    assert(proteina.n_residuos == N && N >= 3, ...
        "n_residuos debe coincidir con size(coords, 1) y ser >= 3.");
    
    if ~isempty(proteina.bfactor)
        assert(numel(proteina.bfactor) == N, "bfactor debe tener longitud N.");
    end
end