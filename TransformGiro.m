clear all;
clc;
close all hidden;

X = imread("imag.jpg");

[M,N,O] = size(X);

angulo = 2*pi / 3;
T = [cos(angulo),-sin(angulo),0; sin(angulo),cos(angulo),0; 0,0,1];


%% Tercer cuadrante (Correccion en vertical y horizontal)
Corr = [M;N;1];
Cuvcorrh = ceil(T*Corr);
Corr = [1;N;1];
Cuvcorrv = ceil(T*Corr);

for ky = 1:M
    for kx = 1:N
        Cxy = [ky; kx; 1];
        Cuv = ceil(T *Cxy);

        % Para ambos angulos
        Cuv(1) = Cuv(1)-Cuvcorrh(1) + 1;
        Cuv(2) = Cuv(2)-Cuvcorrv(2) + 1;
        
        Y(Cuv(1),Cuv(2)) = X(ky,kx);
    end
end

figure();
subplot(121);
imshow(X);
subplot(122);
imshow(Y);