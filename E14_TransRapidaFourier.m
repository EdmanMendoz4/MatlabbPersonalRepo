clc; clear all;

%% Parametros iniciales
[x,fs] = audioread('drums.mp3');
x = x(:,1);
n = (1:length(x)) / fs;

%% Analisis transformada de fourier
ejeF = -fs / 2 : fs / (length(x) - 1) : fs / 2;
X = fft(x); % Transformada rapida, esta reflexionada desfasada
X = fftshift(fft(x)); % Corrige el desfase (Reconstruccion visual)

%% Creacion de filtro frecuencial 

fc = 480;
len_sec1 = 2 * round (fc * length (x) / fs) + mod (length (x),2);
len_sec0 = (length(x) - len_sec1) / 2;

H = [zeros(len_sec0 , 1); ones(len_sec1, 1); zeros(len_sec0 , 1)];

K = [ones(len_sec0 , 1); zeros(len_sec1, 1); ones(len_sec0 , 1)];

%% Filtrado en frecuencia

Y = X .* H;

Z = X .* K;

%% Transformada inversa de Fourier (Regreso a dominio original)
y = ifft(ifftshift(Y));
z = ifft(ifftshift(Z));


% audio = audioplayer (y,fs);
% play(audio);

audio2 = audioplayer (z,fs);
play(audio2);
%% Graficacion 

figure; 
subplot (311);
plot (n, x);
grid on; axis tight; title('senal original');

subplot (312);
plot (ejeF, real(y));
grid on; axis tight; title('parte real de pasabajas');

subplot (313);
plot (ejeF, real(z));
grid on; axis tight; title('parte real de pasaaltas');