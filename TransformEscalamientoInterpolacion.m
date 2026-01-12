clear all;
clc;
close all hidden;

X = imread("imag.jpg");
X = im2double(rgb2gray(X));

% Factores de escalado
Cx = 1;
Cy = 0.25;

[M, N] = size(X);
newM = round(M * Cy);
newN = round(N * Cx);

Y = zeros(newM, newN);  % Imagen de salida

for i = 1:newM
    for j = 1:newN
        % Coordenadas inversas del pixel original
        x = j / Cx;
        y = i / Cy;

        % Coordenadas vecinas
        x1 = floor(x); x2 = ceil(x);
        y1 = floor(y); y2 = ceil(y);

        % Limitar los índices
        x1 = max(1, min(x1, N));
        x2 = max(1, min(x2, N));
        y1 = max(1, min(y1, M));
        y2 = max(1, min(y2, M));

        % Pesos
        dx = x - x1;
        dy = y - y1;

        % Interpolación bilineal
        Q11 = X(y1, x1);
        Q21 = X(y1, x2);
        Q12 = X(y2, x1);
        Q22 = X(y2, x2);

        Y(i,j) = (1-dx)*(1-dy)*Q11 + dx*(1-dy)*Q21 + (1-dx)*dy*Q12 + dx*dy*Q22;
    end
end
figure;
imshow(Y);
title('Imagen escalada con interpolación bilineal');
