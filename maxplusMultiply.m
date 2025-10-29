function C = maxplusMultiply(A, B)
    % MAXPLUSMULTIPLY - Perkalian matriks dalam aljabar max-plus
    % Input:
    %   A, B : Matriks n×n (boleh ukuran lain, asal kolom A = baris B)
    % Output:
    %   C    : Matriks hasil A ? B dalam aljabar max-plus
    %
    % Operasi max-plus:
    %   (A ? B)_ij = max_k (A_ik + B_kj)

    [n, m] = size(A);
    [p, q] = size(B);

    if m ~= p
        error('Ukuran matriks tidak cocok untuk perkalian max-plus.');
    end

    % Inisialisasi hasil dengan -inf (elemen netral max)
    C = -inf(n, q);

    % Perkalian max-plus
    for i = 1:n
        for j = 1:q
            for k = 1:m
                C(i,j) = max(C(i,j), A(i,k) + B(k,j));
            end
        end
    end
end
