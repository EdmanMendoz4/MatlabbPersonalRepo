clear all; close all hidden; clc;

%% Parametros iniciales
f = 3;
t = 0.01:0.01:5;
% Senal senoidal simple
% x = 2 + 0.4 * cos(2 * pi * f * t) - 6 * sin(2 * pi * f * t);

% Senal senoidal aleatoria
x = randn(1,500);

%% Calculo de coeficientes de Fourier
% fest = f;       % Si la frecuencia no empata la f original truena (no estima bien)
% N = length(x)   % El periodo debe ser multiplo del periodo fundamental
% a0 = sum(x) / N
% an = (2 / N) * sum(x .* cos(2 * pi * fest * t))
% bn = (2 / N) * sum(x .* sin(2 * pi * fest * t))
% 
% y = a0 / 2 + an .* cos(2 * pi * fest * t) + bn .* sin (2 * pi * fest * t);


%% Modelo de estimacion
% y = a0 / 2 + an .* cos(2 * pi * fest * t) + bn .* sin (2 * pi * fest * t);

%% Calculo de coeficientes de Fourier con un for
Ncoef = 5000;
N = length(x);   % El periodo debe ser multiplo del periodo fundamental
a0 = sum(x) / N;
for k = 1: Ncoef;
    fest = k / 20;
    an(k) = (2 / N) * sum(x .* cos(2 * pi * fest * t));
    bn(k) = (2 / N) * sum(x .* sin(2 * pi * fest * t));
end


%% Modelo de estimacion con un for
y = 0; 
for k = 1:Ncoef
    fest = k / 20;
    y = y + (1/2) * an(k) .* cos(2 * pi * fest * t(1:N)) + bn(k) .* sin (2 * pi * fest * t(1:N));
end

%% Graficacion

figure; 
subplot (211); plot(t,x);
grid on; axis tight; title('senal original');
xlabel('tiempo en segundos'); ylabel('amplitud de la senal');
subplot(212); plot(t(1:N),y(1:N));
grid on; axis tight; title('senal estimada mediante coef de fourier');
xlabel('tiempo en segundos'); ylabel('amplitud de la senal');
