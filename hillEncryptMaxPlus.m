function ciphertext = hillEncryptMaxPlus(plaintext, K)
    % HILLENCRYPTMAXPLUS - Enkripsi Hill Cipher berbasis aljabar max-plus
    % Input:
    %   plaintext : string huruf kapital (A?Z)
    %   K         : matriks kunci n×n dalam aljabar max-plus (integer)
    % Output:
    %   ciphertext: string hasil enkripsi

    % Konversi huruf ke angka 0?25
    P = double(plaintext) - double('A');

    % Panjang blok kunci
    n = size(K,1);

    % Tambahkan padding jika perlu
    if mod(length(P), n) ~= 0
        P = [P, zeros(1, n - mod(length(P), n))];
    end

    % Pisahkan plaintext ke dalam blok ukuran n
    numBlocks = length(P)/n;
    ciphertext = '';

    for b = 1:numBlocks
        block = P((b-1)*n+1 : b*n)';

        % Enkripsi dengan operasi max-plus:
        % C_i = max_j (K_ij + P_j)
        C = -inf(n,1);
        for i = 1:n
            for j = 1:n
                C(i) = max(C(i), K(i,j) + block(j));
            end
        end

        % Modulo 26 agar kembali ke huruf (opsional, untuk rentang A?Z)
        C = mod(round(C), 26);

        % Konversi ke huruf kapital
        ciphertext = [ciphertext, char(C' + double('A'))];
    end
end
