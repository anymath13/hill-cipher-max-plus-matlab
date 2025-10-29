%% ==========================================================
%  TRIAL 1000x HILL CIPHER - ALGEBRA MAX-PLUS (PLAINTEXT = 'HELLO')
%  Menampilkan persentase keberhasilan & kunci yang berhasil
%  ==========================================================
clc; clear; close all;

numTrials = 10;   % jumlah percobaan
n = 2;              % ukuran matriks kunci
plaintext = 'HELLO';
success = 0; fail = 0;
K_success = {};     % simpan kunci yang berhasil

for t = 1:numTrials
    %% === 1. Generate matriks kunci acak
    %K = randi([-5 50], n, n);
    %K=generateDiagonalMaxPlus(n, -10, 10)
    %K=generateUpperTriangularMaxPlus(n,-10,10)
    

    %% === 2. Plaintext (tetap 'HELLO')
    P_num = double(plaintext) - double('A');
    len_asli = length(P_num);

    % Padding jika panjang tidak kelipatan ukuran blok
    if mod(length(P_num), n) ~= 0
        pad = zeros(1, n - mod(length(P_num), n)); % dummy = 'A' (0)
        P_num = [P_num, pad];
    end

    % Bentuk matriks plaintext (tiap kolom = 1 blok)
    numBlocks = length(P_num) / n;
    P_mat = reshape(P_num, n, numBlocks);

    %% === 3. Enkripsi max-plus
    C = zeros(size(P_mat));
    for b = 1:numBlocks
        C(:, b) = maxplusMultiply(K, P_mat(:, b));
    end

    %% === 4. Dekripsi max-plus
    P_dec = hillDecryptMaxPlus(C, K);

    % Hilangkan padding dan ubah ke huruf
    P_mod = mod(round(P_dec(:)'), 26);
    P_mod = P_mod(1:len_asli);
    decrypted = char(P_mod + double('A'));

    %% === 5. Evaluasi hasil
    if strcmp(decrypted, plaintext)
        success = success + 1;
        K_success{end+1} = K;  %#ok<SAGROW>
    else
        fail = fail + 1;
    end
end

%% === 6. Statistik hasil
successRate = (success / numTrials) * 100;
failRate = (fail / numTrials) * 100;

fprintf('\n==============================\n');
fprintf('Plaintext: %s\n', plaintext);
fprintf('Total Percobaan : %d\n', numTrials);
fprintf('Berhasil Dekripsi : %d (%.2f%%)\n', success, successRate);
fprintf('Gagal Dekripsi   : %d (%.2f%%)\n', fail, failRate);
fprintf('==============================\n');

%% === 7. Tampilkan beberapa kunci yang berhasil
if ~isempty(K_success)
    fprintf('\nBeberapa kunci yang BERHASIL:\n');
    maxShow = min(10, numel(K_success));
    for i = 1:maxShow
        fprintf('\nKunci #%d:\n', i);
        disp(K_success{i});
    end
else
    fprintf('Tidak ada kunci yang berhasil.\n');
end
