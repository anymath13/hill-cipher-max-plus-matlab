function P_all = hillDecryptMaxPlus(C, K)
    % HILLDECRYPTMAXPLUS - Dekripsi Hill Cipher berbasis aljabar max-plus
    % Input dan output berupa matriks numerik (bukan string)
    %
    % Input:
    %   C : matriks ciphertext (n x m) numerik
    %       Setiap kolom = 1 blok ciphertext
    %   K : matriks kunci (n x n)
    %
    % Output:
    %   P_all : matriks plaintext hasil dekripsi (n x m)
    %
    % Rumus residuasi:  P_j = min_i (C_i - K_ij)
    % atau secara blok:  P = solveMaxPlus(K, C(:,b))

    % Ukuran blok
    [n, numBlocks] = size(C);

    % Inisialisasi hasil dekripsi
    P_all = zeros(n, numBlocks);

    % Dekripsi setiap blok
    for b = 1:numBlocks
        % Ambil kolom ciphertext ke-b
        block = C(:, b);

        % Gunakan fungsi solveMaxPlus untuk menghitung P
        P = solveMaxPlus(K, block);

        % Simpan ke kolom hasil
        P_all(:, b) = P;
    end

    % Tampilkan hasil
    disp('=== Matriks Plaintext (hasil dekripsi max-plus) ===');
    disp(P_all);
end
