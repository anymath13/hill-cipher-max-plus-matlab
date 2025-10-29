function A = generateDiagonalMaxPlus(n, minVal, maxVal)
    % GENERATEDIAGONALMAXPLUS
    % Membuat matriks diagonal acak dalam aljabar max-plus.
    %
    % Input:
    %   n       : ukuran matriks (n x n)
    %   minVal  : nilai minimum elemen diagonal
    %   maxVal  : nilai maksimum elemen diagonal
    %
    % Output:
    %   A       : matriks diagonal acak dengan -inf di luar diagonal
    %
    % Contoh:
    %   A = generateDiagonalMaxPlus(4, 0, 9);

    % Inisialisasi semua elemen dengan -inf (elemen netral untuk max)
    A = -inf(n, n);

    % Generate elemen diagonal secara acak
    diagElements = randi([minVal, maxVal], 1, n);

    % Isi diagonalnya
    for i = 1:n
        A(i, i) = diagElements(i);
    end
end
