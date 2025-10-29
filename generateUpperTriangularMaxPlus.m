function A = generateUpperTriangularMaxPlus(n, minVal, maxVal)
    % GENERATEUPPERTRIANGULARMAXPLUS
    % Membuat matriks segitiga atas acak dalam aljabar max-plus.
    %
    % Input:
    %   n       : ukuran matriks (n x n)
    %   minVal  : nilai minimum entri acak
    %   maxVal  : nilai maksimum entri acak
    %
    % Output:
    %   A       : matriks segitiga atas dengan nilai acak di diagonal dan atasnya,
    %             serta -inf di bawah diagonal.
    %
    % Contoh:
    %   A = generateUpperTriangularMaxPlus(5, 0, 9);

    % Inisialisasi semua elemen dengan -inf (elemen netral max)
    A = -inf(n, n);

    % Isi bagian segitiga atas (termasuk diagonal)
    for i = 1:n
        for j = i:n
            A(i, j) = randi([minVal, maxVal]);
        end
    end
end
