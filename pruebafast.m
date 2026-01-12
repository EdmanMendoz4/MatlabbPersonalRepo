X = imread('color.jpg');
X = im2double(X);
a = 1;

[II, JJ] = filtrofreq2d(X, 'Perfecto', 'PasaAltas', a);
[KK, LL] = filtrofreq2d(X, 'Perfecto', 'PasaBajas', a);

figure;
subplot(221); mesh(JJ); title('Hanning Pasa Altas');
subplot(222); imshow(real(II)); title('Hanning Pasa Altas');
subplot(223); mesh(LL); title('Hanning Pasa Bajas');
subplot(224); imshow(real(KK)); title('Hanning Pasa Bajas');