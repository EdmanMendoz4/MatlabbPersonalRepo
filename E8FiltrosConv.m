%% 29/01/2025
clear all;
clc;
close all hidden;

X = imread("imag.jpg");

X = im2double(X); % Valores decimales entre 1 y 0
X = rgb2gray(X);

n = 21;
H = ones(n)/(n^2);     %Pasa Bajas (matriz de 1/h)

%H = [-1,-1,-1;-1,8,-1;-1,-1,-1]; %Pasa Altas

%H = [-2,0,2;-2,0,2;-2,0,2];

Y = conv2(X,H,'same');

figure()
subplot (121)
imshow(X); title ("Original");
subplot (122);
imshow(Y); title ('Filtrada');
