%% 29/01/2025 Matriz toeplitz
clear all;
clc;
close all hidden;

X = imread("imag.jpg");

% Girar la imagen
% angulo = -90;
% X = imrotate(X, angulo);

X = im2double(X); % Valores decimales entre 1 y 0
% imtool(X);
%%
sigma = 0.1;
X = rgb2gray(X);
t = 0.01: 0.01 :10;
x = exp((-t.^2)/sigma);
%%
[M, N, O] = size(X);
x = [x, zeros(1,M - length(x))];
h = toeplitz(x);
h = h/sum(h(M/2,:));
Y = h * X;

% figure(10);
% mesh(h);
figure(11);
imshow(Y);




