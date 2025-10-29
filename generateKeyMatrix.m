function K = generateKeyMatrix()
    % Generate random 2x2 integer matrix as a key
    minVal = -10;   % batas bawah nilai entri
    maxVal = 10;    % batas atas nilai entri
    
    % Membuat matriks 2x2 dengan elemen integer acak
    K = randi([minVal, maxVal], 2, 2);
end
