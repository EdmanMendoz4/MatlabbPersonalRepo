X = imread('color.jpg');
X = im2double(X);

[A, B] = filtrofreq2d(X, 'Barlett', 'PasaAltas', 0.4);
[C, D] = filtrofreq2d(X, 'Barlett', 'PasaBajas', 0.4);
[E, F] = filtrofreq2d(X, 'Barlett', 'PasaBanda', 0.6, 0.05, 0.5);
[G, H] = filtrofreq2d(X, 'Barlett', 'RechazaBanda', 0.6, 0.05, 0.5);

[I, J] = filtrofreq2d(X, 'Hanning', 'PasaAltas', 0.4);
[K, L] = filtrofreq2d(X, 'Hanning', 'PasaBajas', 0.4);
[M, N] = filtrofreq2d(X, 'Hanning', 'PasaBanda', 0.6, 0.05, 0.5);
[O, P] = filtrofreq2d(X, 'Hanning', 'RechazaBanda', 0.6, 0.05, 0.5);

[Q, R] = filtrofreq2d(X, 'Coseno', 'PasaAltas', 0.4);
[S, T] = filtrofreq2d(X, 'Coseno', 'PasaBajas', 0.4);
[U, V] = filtrofreq2d(X, 'Coseno', 'PasaBanda', 0.6, 0.05, 0.5);
[W, Y] = filtrofreq2d(X, 'Coseno', 'RechazaBanda', 0.6, 0.05, 0.5);

[AA, BB] = filtrofreq2d(X, 'Gauss', 'PasaAltas', 0.3);
[CC, DD] = filtrofreq2d(X, 'Gauss', 'PasaBajas', 0.3);
[EE, FF] = filtrofreq2d(X, 'Gauss', 'PasaBanda', 0.3, 0.05, 0.5);
[GG, HH] = filtrofreq2d(X, 'Gauss', 'RechazaBanda', 0.3, 0.05, 0.5);

[II, JJ] = filtrofreq2d(X, 'GaussMod', 'PasaAltas', 0.1, 6);
[KK, LL] = filtrofreq2d(X, 'GaussMod', 'PasaBajas', 0.1, 6);
[MM, NN] = filtrofreq2d(X, 'GaussMod', 'PasaBanda', 0.1, 6, 0.05, 0.5);
[OO, PP] = filtrofreq2d(X, 'GaussMod', 'RechazaBanda', 0.1, 6, 0.05, 0.5);

imshow(X); title('Imagen Original');

figure;
subplot(241); mesh(B); title('Barlett Pasa Altas');
subplot(242); imshow(real(A)); title('Barlett Pasa Altas');
subplot(243); mesh(D); title('Barlett Pasa Bajas');
subplot(244); imshow(real(C)); title('Barlett Pasa Bajas');
subplot(245); mesh(F); title('Barlett Pasa Banda');
subplot(246); imshow(real(E)); title('Barlett Pasa Banda');
subplot(247); mesh(H); title('Barlett Rechaza Banda');
subplot(248); imshow(real(G)); title('Barlett Rechaza Banda');

figure;
subplot(241); mesh(J); title('Hanning Pasa Altas');
subplot(242); imshow(real(I)); title('Hanning Pasa Altas');
subplot(243); mesh(L); title('Hanning Pasa Bajas');
subplot(244); imshow(real(K)); title('Hanning Pasa Bajas');
subplot(245); mesh(N); title('Hanning Pasa Banda');
subplot(246); imshow(real(M)); title('Hanning Pasa Banda');
subplot(247); mesh(P); title('Hanning Rechaza Banda');
subplot(248); imshow(real(O)); title('Hanning Rechaza Banda');

figure;
subplot(241); mesh(R); title('Coseno Pasa Altas');
subplot(242); imshow(real(Q)); title('Coseno Pasa Altas');
subplot(243); mesh(T); title('Coseno Pasa Bajas');
subplot(244); imshow(real(S)); title('Coseno Pasa Bajas');
subplot(245); mesh(V); title('Coseno Pasa Banda');
subplot(246); imshow(real(U)); title('Coseno Pasa Banda');
subplot(247); mesh(Y); title('Coseno Rechaza Banda');
subplot(248); imshow(real(W)); title('Coseno Rechaza Banda');

figure;
subplot(241); mesh(BB); title('Gauss Pasa Altas');
subplot(242); imshow(real(AA)); title('Gauss Pasa Altas');
subplot(243); mesh(DD); title('Gauss Pasa Bajas');
subplot(244); imshow(real(CC)); title('Gauss Pasa Bajas');
subplot(245); mesh(FF); title('Gauss Pasa Banda');
subplot(246); imshow(real(EE)); title('Gauss Pasa Banda');
subplot(247); mesh(HH); title('Gauss Rechaza Banda');
subplot(248); imshow(real(GG)); title('Gauss Rechaza Banda');

figure;
subplot(241); mesh(JJ); title('Gauss Modificado Pasa Altas');
subplot(242); imshow(real(II)); title('Gauss Modificado Pasa Altas');
subplot(243); mesh(LL); title('Gauss Modificado Pasa Bajas');
subplot(244); imshow(real(KK)); title('Gauss Modificado Pasa Bajas');
subplot(245); mesh(NN); title('Gauss Modificado Pasa Banda');
subplot(246); imshow(real(MM)); title('Gauss Modificado Pasa Banda');
subplot(247); mesh(PP); title('Gauss Modificado Rechaza Banda');
subplot(248); imshow(real(OO)); title('Gauss Modificado Rechaza Banda');