clc; clear all;

%% Parametros iniciales
imagen = imread ('letras.jpg');
X = im2double (imagen);
X = rgb2gray (X);

%% Analisis Transformada de Fourier

[M,N] = size(X);

X = fftshift(fft2(X));

escala = 2.4;
M_scale = escala * M;
N_scale = escala * N;
new_img = zeros(round(M_scale) + (mod(round(M_scale) , 2) ~= mod(M,2)) ... 
    , round(N_scale) + (mod(round(N_scale),2) ~= mod(N,2)));

[Y,Z] = size(new_img);
pos1 = (Y - M) / 2; 
pos2 = (Z - N) / 2;

new_img(pos1 + 1: pos1 + M, pos2 + 1: pos2 + N) = X;

y = abs(ifft2(ifftshift(new_img)));
y = y / max(y(:)); 


 %% Graficas
figure; 
subplot(121); imshow(imagen); title('Imagen original');
subplot(122); imshow(y); title('Imagen redimensionada');