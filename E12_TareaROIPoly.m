clear all;
clc;
close all hidden;


X = imread("color.jpg");
X = im2double(X);

%%roipoly
figure, imshow(X);
title("Seleccione una región y presione Enter");
mask = roipoly; % Selección manual de la región

%% Convertir imagen a HSV
[H, S, V] = rgb2hsv(X);

% Calcular el color promedio de valores HSV de la mascara
ref_H = mean(H(mask));
ref_S = mean(S(mask));
ref_V = mean(V(mask));

umbral = 30/255;

%% Crear máscara combinada
capa_H = (H > ref_H - umbral) & (H < ref_H + umbral);
capa_S = (S > ref_S - umbral) & (S < ref_S + umbral);
capa_V = (V > ref_V - umbral) & (V < ref_V + umbral);
seccion = capa_H .* capa_S .* capa_V; % Máscara combinada

%% Aplicar la máscara a la imagen
Y = X;
for k = 1:3
    Y(:,:,k) = X(:,:,k) .* seccion; % Aplicar máscara en la dimension RGB
end

%% Mostrar el color seleccionado
solid_color = max(Y,[],[1 2]);

%% Figuras
figure()
subplot(231); imshow(capa_H);title("Mascara H");
subplot(232); imshow(capa_S);title("Mascara S");
subplot(233); imshow(capa_V);title("Mascara V");
subplot(234); imshow(solid_color);title("Color seleccionado");
subplot(235); imshow(Y);title("Segmentacion");
subplot(236); imshow(X);title("Imagen Original");

