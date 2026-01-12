clear all;
clc;
close all hidden;

X = imread("color.jpg");
X = im2double(X);


%% Mascara = roipoly; Para seleccionar una region manualmente y sacar promedio de colores

[H,S,V] = rgb2hsv(X);
ref_RGB(:,:,1) = 0.67;
ref_RGB(:,:,2) = 0;
ref_RGB(:,:,3) = 0.60;

[ref_H,ref_S,ref_V] = rgb2hsv(ref_RGB);
umbral = 30/255;
 
capa_H = H > ref_H-umbral & H < ref_H + umbral;
capa_S = S > ref_S-umbral & S < ref_S + umbral;
capa_V = V > ref_V-umbral & V < ref_V + umbral;
seccion = capa_H.*capa_S.*capa_V;

Y=X;
for k = 1:3
    Y(:,:,k) = X(:,:,k).*seccion;
end

figure()
subplot(231); imshow(seccion);
subplot(232); imshow(capa_H);
subplot(233); imshow(capa_S);
subplot(234); imshow(capa_V);
subplot(235); imshow(Y);
subplot(236); imshow(X);