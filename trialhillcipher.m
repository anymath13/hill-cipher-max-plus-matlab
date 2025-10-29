%% ==========================================================
%  TRIAL 1000x HILL CIPHER - ALGEBRA MAX-PLUS
%  Menampilkan persentase hasil & kunci yang berhasil
%  ==========================================================
clc; clear; close all;

numTrials = 10000;   % jumlah percobaan
n = 2;              % ukuran kunci
alphabet = 'A':'Z';

success = 0; fail = 0;
K_success = {};     % simpan kunci yang berhasil

for t = 1:numTrials
    %% === 1. Generate kunci acak K
    K = randi([-100 100], n, n);

    %% === 2. Generate plaintext acak panjang 5 huruf
    L = 5;
    plaintext = alphabet(randi(numel(alphabet), 1, L));

    %% === 3. Ubah plaintext ke angka (A=0,...,Z=25)
    P_num = double(plaintext) - double('A');
    len_asli = length(P_num);

    % Padding jika perlu
    if mod(length(P_num), n) ~= 0
        pad = zeros(1, n - mod(length(P_num), n)); % dummy 'A'
        P_num = [P_num, pad];
    end

    % Bentuk matriks plaintext
    numBlocks = length(P_num) / n;
    P_mat = reshape(P_num, n, numBlocks);

    %% === 4. Enkripsi max-plus
    C = zeros(size(P_mat));
    for b = 1:numBlocks
        C(:, b) = maxplusMultiply(K, P_mat(:, b));
    end

    %% === 5. Dekripsi max-plus
    P_dec = hillDecryptMaxPlus(C, K);

    % Hilangkan padding dan ubah ke huruf
    P_mod = mod(round(P_dec(:)'), 26);
    P_mod = P_mod(1:len_asli);
    decrypted = char(P_mod + double('A'));

    %% === 6. Evaluasi hasil
    if strcmp(decrypted, plaintext)
        success = success + 1;
        K_success{end+1} = K;  %#ok<SAGROW>
    else
        fail = fail + 1;
    end
end

%% === 7. Statistik hasil
successRate = (success / numTrials) * 100;
failRate = (fail / numTrials) * 100;

fprintf('\n==============================\n');
fprintf('Total Percobaan : %d\n', numTrials);
fprintf('Berhasil Dekripsi : %d (%.2f%%)\n', success, successRate);
fprintf('Gagal Dekripsi   : %d (%.2f%%)\n', fail, failRate);
fprintf('==============================\n');

%% === 8. Tampilkan beberapa kunci yang berhasil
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
