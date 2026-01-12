%% Tarea 1 - Algoritmo LS-CLS
clear;
clc; clear all;  close all hidden;

%% 1. Cargar imagen y convertila a vector
I = imread('ovulo.jpeg');    % Cargar imagen
I = rgb2gray(I);         % Convertir a escala de grises

% Recortar la imagen para que ambas dimensiones sean pares
if mod(size(I, 1), 2) ~= 0  % Si el número de filas es impar
    I = I(1:end-1, :);      % Eliminar la última fila
end
if mod(size(I, 2), 2) ~= 0  % Si el número de columnas es impar
    I = I(:, 1:end-1);      % Eliminar la última columna
end

V = im2double(I);        % Convertir a doble precisión (0-1)

[M, N] = size(I);          % Obtener dimensiones

%% 2. Definir la matriz del sistema S (Toeplitz Basado en Filtro Gaussiano)
% para distorsion en horizontal
n = 10;
t = 1/n:1/n:n;
sigma = 0.6;
h = exp((-t.^2)/(2*sigma^2));
h = [h,zeros(1,N-length(h))];
S = toeplitz(h);  % Generar la matriz Toeplitz para imágenes
S = S/sum(S(N/2,:));

%% 2.5 Matriz S para distorsion vertical
h_v = exp((-t.^2)/(2*sigma^2));
h_v = [h_v,zeros(1,M-length(h_v))];
S_v = toeplitz(h_v);  % Generar la matriz Toeplitz para imágenes
S_v = S_v/sum(S_v(M/2,:));

%% 3. Agreagar ruido 
N0 = 0.00001;
Noise = randn(M,N) * sqrt(N0); % Ruido gaussiano

%% 4. Generacion de la matriz de datos U
U = V * S + Noise;  % Imagen degradada 
U_v = S_v * V + Noise;

U_full = (U + U_v) / 2;
%% 5. Restauración con LS
Estimate_LS =  U * inv((S')*S)*(S'); 
Estimate_LS_v =  inv((S_v')*S_v)*(S_v') * U_v;

LS_final = (Estimate_LS_v + Estimate_LS) / 2;
%% 6. Restauración con CLS
Alpha = 0.001;
Estimate_CLS = U * inv(S'*S+Alpha*eye(N))*S';
Estimate_CLS_v = inv(S_v'*S_v+Alpha*eye(M))*S_v' * U_v;

CLS_final = (Estimate_CLS_v + Estimate_CLS) / 2;

%% 7. Mostrar Resultados
figure();

subplot(2,3,1); imshow(V, []); title('Imagen Original');
subplot(2,3,2); imshow(U_full, []); title('Imagen Degradada (U)');
subplot(2,3,3); imshow(Noise, []); title('Ruido Añadido');

subplot(2,3,4); imshow(S, []); title('Matriz S');
subplot(2,3,5); imshow(LS_final, []); title('Restauración LS');
subplot(2,3,6); imshow(CLS_final, []); title('Restauración CLS');

%% 7.5 Restauración con WCLS
b=zeros(N,1);
b(1)=2;
b(2)=1;
Mh=toeplitz(b);
Mh(1,1)=1;
Mh(N,N)=1;
W = eye(N);  % Matriz de ponderación horizontal

b=zeros(M,1);
b(1)=2;
b(2)=1;
Mv=toeplitz(b);
Mv(1,1)=1;
Mv(M,M)=1;
W_v = eye(M); % Matriz de ponderación vertical

Estimate_WCLS = U * inv(S'*Mh*S + Alpha * eye(N)) * S' * Mh;
Estimate_WCLS_v = inv(S_v'*Mv*S_v + Alpha * eye(M)) * S_v' * Mv * U_v;

WCLS_final = (Estimate_WCLS + Estimate_WCLS_v) / 2;

%% 8. Restauración con BMR

% Suposición: mv ~ estimación CLS
mv = CLS_final;

% Covarianza del ruido (Ruido blanco gaussiano)
Rn = N0 * eye(M);  % Para columnas
Rn_v = N0 * eye(N);  % Para filas

% Covarianza empírica de la señal: basada en CLS
% (suavizado + penalización por identidad)
Rv = CLS_final * CLS_final' / N + N0 * eye(M);  % Covarianza fila
Rv_v = CLS_final' * CLS_final / M + N0 * eye(N);  % Covarianza columna

% Inversiones necesarias
Mu = inv(Rn);      % Inversa Ruido horizontal
Mu_v = inv(Rn_v);  % Inversa Ruido vertical
Mv = inv(Rv);      % Inversa Señal horizontal
Mv_v = inv(Rv_v);  % Inversa Señal vertical

% Filtro BMR horizontal
W_bmr = inv(S_v'*Mu*S_v + Mv) * S_v' * Mu;
Estimate_BMR = W_bmr' * mv;

Estimate_BMR = mv + W_bmr * (U_v - S_v * mv);

% Filtro BMR vertical
W_bmr_v = inv(S'*Mu_v*S + Mv_v) * S' * Mu_v;
Estimate_BMR_v = mv  *W_bmr_v;

Estimate_BMR_v = (U - mv * S) * W_bmr_v + mv;

% Promedio final
BMR_final = (Estimate_BMR + Estimate_BMR_v) / 2;

%% 9. Metricas a desplegar

% Función auxiliar para IOSNR
IOSNR = @(original, estimada) 10 * log10(sum(original(:).^2) / sum((original(:) - estimada(:)).^2));

% Calcular métricas para cada método
metodos = {'LS', 'CLS', 'WCLS', 'BMR'};
resultados = {LS_final, CLS_final, WCLS_final, BMR_final};

fprintf('\n%-10s | %-8s | %-8s | %-8s | %-8s\n', 'Método', 'PSNR', 'IOSNR', 'MAE', 'SSIM');
fprintf('-----------------------------------------------\n');

for i = 1:length(metodos)
    restaurada = resultados{i};
    
    psnr_val = psnr(restaurada, V);
    iosnr_val = IOSNR(V, restaurada);
    mae_val = mean(abs(V(:) - restaurada(:)));
    ssim_val = ssim(restaurada, V);
    
    fprintf('%-10s | %-8.2f | %-8.2f | %-8.4f | %-8.4f\n', ...
        metodos{i}, psnr_val, iosnr_val, mae_val, ssim_val);
end

fprintf("Norma de diferencia CLS - WCLS: %.6f\n", norm(CLS_final - WCLS_final, 'fro'));
fprintf("Norma de diferencia CLS - BMR:  %.6f\n", norm(CLS_final - BMR_final, 'fro'));

%% 10. Mostrar resultados
figure;
subplot(2,2,1); imshow(LS_final, []); title('LS');
subplot(2,2,2); imshow(CLS_final, []); title('CLS');
subplot(2,2,3); imshow(WCLS_final, []); title('WCLS');
subplot(2,2,4); imshow(BMR_final, []); title('BMR');

