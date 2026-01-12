clc; clear all;

[x,fs] = audioread('Nature.wav');
x = x(:,1);
n = (1:length(x)) / fs;

fc = 4612;
fcos = fc / 2 + fc;
tsinc = -1:1/fs:1;

h = sinc(fc*tsinc);
h_2 = h.*cos(2*pi*fcos*tsinc);

y = conv(x,h_2,'same');
y = y / max (abs(y(:)));

figure()
subplot(311)
plot(n,x); xlabel('Tiempo(s)'); ylabel('Amplitud de la senal'); 
title('Senal original');
grid on; axis tight;

subplot(312)
plot(tsinc,h_2); xlabel('Tiempo(s)'); ylabel('Amplitud de la senal'); 
title('Senal sinc');
grid on; axis tight;

subplot(313)
plot(n,y); xlabel('Tiempo(s)'); ylabel('Amplitud de la senal'); 
title('Senal Convolucionada');
grid on; axis tight;

sound(x, fs);  % Reproducir el audio original
pause(length(x)/fs);
sound(y, fs);  % Reproducir el audio filtrado