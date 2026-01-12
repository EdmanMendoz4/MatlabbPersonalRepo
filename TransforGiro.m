clear all;
clc;
close all hidden;

X = imread("imag.jpg");
X = im2double(rgb2gray(X));
[M, N] = size(X);  % M = filas (alto), N = columnas (ancho)

angulos = 0:30:360;

for i = 1:length(angulos)
    ang = deg2rad(angulos(i));  % Convertir a radianes

    T = [cos(ang), -sin(ang), 0;
         sin(ang),  cos(ang), 0;
         0,         0,        1];

    % Coordenadas de las 4 esquinas (x,y)
    corners = [1,    N,  1,   N;
               1,    1,  M,   M;
               1,    1,  1,   1];

    % Transformar las esquinas
    rotated_corners = T * corners;

    % Encontrar los límites de la nueva imagen
    min_x = floor(min(rotated_corners(1, :)));
    max_x = ceil(max(rotated_corners(1, :)));
    min_y = floor(min(rotated_corners(2, :)));
    max_y = ceil(max(rotated_corners(2, :)));

    new_N = max_x - min_x + 1;  % columnas
    new_M = max_y - min_y + 1;  % filas

    Y = zeros(new_M, new_N);

    for y = 1:M  % filas
        for x = 1:N  % columnas
            coord = [x; y; 1];  % (x, y)
            new_coord = round(T * coord);

            u = new_coord(1) - min_x + 1;
            v = new_coord(2) - min_y + 1;

            if u > 0 && v > 0 && u <= new_N && v <= new_M
                Y(v, u) = X(y, x);  % nota: (fila, columna)
            end
        end
    end

    % Mostrar resultado
    figure;
    imshow(Y, []);
    title(['Rotación: ', num2str(angulos(i)), '°']);
end
