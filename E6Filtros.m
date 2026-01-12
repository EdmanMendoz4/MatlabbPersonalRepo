clc; clear all;

[x,fs] = audioread('Nature.wav');
x = x(:,1);
n = (1:length(x)) / fs;

fc = 1800;
tsinc = -1:1/fs:1;

h = sinc(2 * fc * tsinc) .* (2 * fc / fs);

h_hp = -h;
h_hp(round(length(h_hp)/2)) = h_hp(round(length(h_hp)/2)) + 1;

y = conv(x,h_hp,'same');
y = y / max (abs(y(:)));


figure()
subplot(311)
plot(n,x); xlabel('Tiempo(s)'); ylabel('Amplitud de la senal'); 
title('Senal original');
grid on; axis tight;

subplot(312)
plot(tsinc,h); xlabel('Tiempo(s)'); ylabel('Amplitud de la senal'); 
title('Senal sinc');
grid on; axis tight;

subplot(313)
plot(n,y); xlabel('Tiempo(s)'); ylabel('Amplitud de la senal'); 
title('Senal Convolucionada');
grid on; axis tight;

sound(x, fs);  % Reproducir el audio original
pause(length(x)/fs);
sound(y, fs);  % Reproducir el audio filtrado