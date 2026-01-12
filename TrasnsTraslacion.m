clear all;
clc;
close all hidden;

X = imread("letras.jpg");
X = im2double(rgb2gray(X));
[M, N] = size(X);

% Parámetros de traslación
dy = (0) * M;   % de -M a M ver
dx = -(0.5) * N;  % de -N a N

% Matriz de traslación
T = [1, 0, dy;
     0, 1, dx;
     0, 0, 1];

% Inicializar imagen de salida con mismas dimensiones
Y = zeros(M, N);

for ky = 1:M
    for kx = 1:N
        pos = [ky; kx; 1];
        new_pos = round(T * pos);

        new_y = new_pos(1);
        new_x = new_pos(2);

        % Verificar que la nueva posición esté dentro del marco original
        if new_y >= 1 && new_y <= M && new_x >= 1 && new_x <= N
            Y(new_y, new_x) = X(ky, kx);
        end
    end
end

imshow(Y);

