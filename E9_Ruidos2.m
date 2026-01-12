clear all;
clc;
close all hidden;

X = imread("webcam.jpg");

X = im2double(X); % Valores decimales entre 1 y 0
X = rgb2gray(X);

[M,N] = size (X);


%x_ruido = X + 0.01*randn(M,N);

n = 15;
H = ones(n) / (n^2);

%H = [-1,-1,-1;-1,8,-1;-1,-1,-1];

Y = conv2(X,H,'same');
Y = Y / max(Y(:));
Z = X + 5*Y; %Factor de Y para regular bordes

figure ()
subplot (131); imshow(X); title('Original');
subplot (132); imshow(Z); title('Ruido');
subplot(133); imshow (Y); title('Filtrado');