%% 29/01/2025
clear all;
clc;
close all hidden;

X = imread("imag.jpg");
Z = imread("imagen.jpg");

% Girar la imagen
angulo = -90;
X = imrotate(X, angulo);

X = im2double(X); % Valores decimales entre 1 y 0
imtool(X);
Z = im2double(Z); % Valores decimales entre 1 y 0
imtool(Z);

X = rgb2gray(X);
Z = rgb2gray(Z);

%Xred =Xred;

%% Matrices y operaciones con escalares
% Al sumar o restar un valor escalar a una imágen, se modifica el brillo, 
% se recorre la curva en un histrograma
% Al multiplicar una imágen por un valor escalar, se modifica el constraste, 
% se agranda la curva en un histograma

a = 0.5;
Y = X+a; % suma, resta, multiplicación

figure(1);
subplot(1,2,1);
imshow(X);
title('Imágen Original');
subplot(1,2,2);
imshow(Y);
title('Imágen Modificada');

%% Suma de matrices
% Las imágenes deben tener las mismas dimensiones

Xred = X;%(1688:2407, 996:2075); % Cortar X para que sea del mismo tamaño que Z

W = Xred + Z;

figure(2);
subplot(1,3,1);
imshow(Xred);
title('Imagen X');
subplot(1,3,2);
imshow(Z);
title("Imagen Z");
subplot(1,3,3);
imshow(W);
title('Ambas');





