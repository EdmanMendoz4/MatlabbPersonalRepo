clear all;
clc;
close all hidden;

X = imread("imag.jpg");
X = im2double(X); % Valores decimales entre 1 y 0
X = rgb2gray(X);

%%
[M,N,O] = size(X);
Cx = 2;
Cy = 2;

T = [Cx, 0, 0; 0, Cy, 0; 0,0,1];
for ky = 1:M
    for kx = 1:N
        Cxy = [ky; kx; 1];
        Cuv = ceil(T *Cxy);
        if Cuv(1)<1
            Cuv(1)=1;
        end

        if Cuv(2)<1
            Cuv(2)=1;
        end

        Y(Cuv(1),Cuv(2)) = X(ky,kx);
    end
end

figure;
subplot(121);
imshow(X);
subplot(122);
imshow(Y);

       