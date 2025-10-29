function x = solveMaxPlus(A, b)
    % SOLVEMAXPLUS - Menyelesaikan sistem linear A ? x = b
    % dalam aljabar max-plus
    %
    % Input:
    %   A : matriks (n×n) dengan entri real atau -inf
    %   b : vektor (n×1)
    % Output:
    %   x : solusi minimal dalam aljabar max-plus
    %
    % Definisi operasi:
    %   (A ? x)_i = max_j (A_ij + x_j)
    %   Solusi: x_j = min_i (b_i - A_ij)

    [n, m] = size(A);
    if n ~= length(b)
        error('Ukuran A dan b tidak cocok.');
    end

    % Inisialisasi vektor solusi
    x = zeros(1, m);

    % Hitung x_j = min_i (b_i - A_ij)
    for j = 1:m
        temp = b' - A(:, j)';  % vektor b_i - a_ij
        x(j) = min(temp);
    end

    % Transpos ke bentuk kolom
    x = x';
end
