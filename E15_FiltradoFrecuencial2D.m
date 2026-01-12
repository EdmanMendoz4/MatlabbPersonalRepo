clc; clear all;

%% Parametros iniciales
X = imread ('letras.jpg');
X = im2double (X);
X = rgb2gray (X); 

%% Analisis de Frecuencia
xf = fftshift (fft2 (X));

%% Creacion de filtro en frecuencia

[M,N,O] = size (X);
H = zeros(M,N);
cx = M / 2;
cy = N / 2;
r = 50;
sigma = 0.4;
K = 0.1;
n = 4;

for h = 1 : M
    dx = (h - M / 2) / (N / 2);
    for k = 1: N 
        dy = (k - N / 2) / (N / 2);
        dxy = sqrt((dx^2) + (dy^2));
        %% Filtro para Ventana Gaussiana

        % if (abs(dx) < sigma && abs(dy) < sigma)
        %     H(h,k) = cos((pi * dx) / (2 * sigma)) * cos((pi * dy) / (2 * sigma));
        % end


        %% Filtro para Ventana Gaussiana modificada

            % H(h,k) = exp(- (dxy ^ n) / K);


        %% Filtro Ventana Hanning
        % if ( dxy < sigma)
        %     H(h,k) = 0.5 * (cos((pi * dxy) / sigma) + 1);
        % end

        %% Filtro 'Perfecto' en base de un radio
        % if ( (((h-cx)^2) + ((k - cy)^2)) < r^2)
        %     H(h,k) = 0;
        % end

        %% Filtro para Ventana Barlett
        if dxy / sigma < 1
            H(h,k) = 1 - (dxy / sigma);
        end
        
    end
end
 %% Filtrado en frecuencia

% Para hacer un pasa altas, 1 - la funcion H
Yf = xf .* H;

%% Transformada inversa de Fourier (Regreso a dominio original)
y = ifft2(ifftshift(Yf));

 %% Graficas
figure; 
subplot(221); imshow(X); title('Imagen original');
subplot(222); imshow(real(xf)); title('Magnitud de FT');
subplot(223); mesh(H); title('Filtro');
subplot(224); imshow(real(y)); title('Imagen Filtrada');