clc; clear all;

%% Parametros iniciales
info = dicominfo("Examen C.dcm");
X = dicomread ('Examen C.dcm');
%X = imread('webcam.jpg');
% X = im2gray(X);
% [d,c] = size(X);

%% Inciso b
n = 2;
X1 = X(1:n:end, 1:n:end,:);
impixel(X1,62,62)

%% Inciso c
X1 = im2double(X1);

%% Inciso d
n = 0.3077;
Y = X1(1:n:end, 1:n:end,:);

bits = 4;
n = 2^bits - 1;  % 15
Y = Y / max(Y(:));
Z = round(Y * n) / n;
figure; subplot(111);imhist(Z);

%% Inciso e
Lap = [ -1,0,-1;
        0,4,0;
        -1,0,-1];

Bord = conv2(Z,Lap,'same');
Bord = Bord / max(Bord(:));
Bord_escalado = Bord * 0.15;
Z1 = Z + Bord_escalado;
Z1 = max(min(Z1, 1), 0);
energia_no_normalizada = sum(Z1(:).^2)

%% Inciso f
[M,N] = size(Z1);
[MM,NN] = size(X);

if (MM * NN) < (M*N)
    menor = X;
    factor = (M / MM);
else
    menor = Z1; 
    factor = (MM / M);
end

[M,N] = size(menor);
menor = fftshift(fft2(menor));

M_scale = factor * M;
N_scale = factor * N;
new_img = zeros(round(M_scale) + (mod(round(M_scale) , 2) ~= mod(M,2)) ... 
    , round(N_scale) + (mod(round(N_scale),2) ~= mod(N,2)));

[MM,NN] = size(new_img);
pos1 = (MM - M) / 2; 
pos2 = (NN - N) / 2;

new_img(pos1 + 1: pos1 + M, pos2 + 1: pos2 + N) = menor;

X = abs(ifft2(ifftshift(new_img)));
X = X / max(X(:)); 

psnr_value = psnr(Z1, X)
snr_X = snr(X(:));
snr_Z1 = snr(Z1(:));
iosnr_value = snr_Z1 - snr_X
mae_value = mean(abs(Z1(:) - X(:)))
ssim_value = ssim(Z1, X)


%% Inciso g
A = filtrofreq2d(Z1,'GaussMod','PasaBajas',0.3,4);
media = mean(A(:))

%% Graficacion de resultados
figure;
subplot(1, 2, 1); imshow(X, []); title('Imagen Original redimensionada X');
subplot(1, 2, 2); imshow(A, []); title('Imagen transformada A');