clear all;
clc;
close all hidden;

imagen = imread("letras.jpg");
imagen = im2double(rgb2gray(imagen));
[M, N] = size(imagen);  % M: filas (alto), N: columnas (ancho)

% Factores de inclinación
shx = 0;    % inclinación horizontal de -1 a 1
shy = 0.2;  % inclinación vertical de -1 a 1

% Matriz de transformación (shear)
T = [1, shx, 0;
     shy, 1,  0;
     0,  0,  1];

% Coordenadas de las 4 esquinas (en orden: x, y)
corners = [1,   N,   1,  N;
           1,   1,   M,  M;
           1,   1,   1,  1];

% Aplicar la transformación
new_corners = T * corners;

% Calcular los nuevos límites de la imagen
min_x = floor(min(new_corners(1, :)));
max_x = ceil(max(new_corners(1, :)));
min_y = floor(min(new_corners(2, :)));
max_y = ceil(max(new_corners(2, :)));

new_width  = max_x - min_x + 1;  % columnas
new_height = max_y - min_y + 1;  % filas

Y = zeros(new_height, new_width);  % imagen resultante

for y = 1:M  % filas
    for x = 1:N  % columnas
        pos = [x; y; 1];  % coordenadas (x, y)
        new_pos = round(T * pos);

        new_x = new_pos(1) - min_x + 1;  % columna en imagen destino
        new_y = new_pos(2) - min_y + 1;  % fila en imagen destino

        if new_y > 0 && new_x > 0 && new_y <= new_height && new_x <= new_width
            Y(new_y, new_x) = imagen(y, x);  % recordar: (fila, columna)
        end
    end
end

imshow(Y, []);
title(sprintf("Inclinación horizontal: %.2f, vertical: %.2f", shx, shy));
