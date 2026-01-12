clear;

% ------------------Parametros iniciales ----------------------------------
N0=0.001; % The noise spectral density
N=128; % Dimension of the data
Ampl=10; % The maximum value of the information vector magnitude
K=5; % The width of the system spread function

% ------------------Formation of the information vector--------------------
v=zeros(N,1);
v(30,1)=0.6*Ampl; v(45,1)=0.1*Ampl; v(90,1)=0.4*Ampl;

% Mean value para algoritmo WCLS
mv=zeros(N,1);
mv(28,1)=0.6*Ampl; mv(47,1)=0.1*Ampl; mv(92,1)=0.4*Ampl;

%---------------------- Formation of the noise vector n -------------------
Noise=randn(N,1)*sqrt(N0);

%---------------------- Formation of the system matrix S ------------------
%---------------------- for the system spread function: |sin(x)/x| ------
a=zeros(N,1);
for i=1:2*floor(K/2),
 a(i+1)=abs(sin(pi*i/floor(K/2))/(pi*i/floor(K/2)));
end
a(1)=1;
S=toeplitz(a);

%---------------------- Formation of the data vector u --------------------
u = S*v + Noise;
HWnd3 = figure;
figure(HWnd3)
subplot(2,2,1)
plot(v);
title('v');
subplot(2,2,2)
plot(Noise);
title('n');
subplot(2,2,3);
mesh(S);
title('S');
subplot(2,2,4);
plot(u);
title('u');


%----------------- Formation of the weighting matrices ( WCLS ))-------
Mu=(1/N0)*eye(N);
b=zeros(N,1);
b(1)=2;
b(2)=-1;
Mv=toeplitz(b);
Mv(1,1)=1;
Mv(N,N)=1;
I=eye(N);
m1 = 1;
Mv = I + m1 * Mv;

%-- Estimation of the signal vector v using the WCLS algorithm-----------

Alpha = 0.2; % The regularization parameter
W=inv(S'*Mu*S+Alpha*Mv)*S'*Mu;
EstimateWCLS = mv+W*(u-S*mv);


%------------ Estimation of the signal vector v using the LS algorithm-----
EstimateLS = inv((S')*S)*(S')*u;

%------------ Estimation of the signal vector v using the CLS algorithm----
EstimateCLS=zeros(N);
Alpha=0.001;
EstimateCLS=inv(S'*S+Alpha*eye(N))*S'*u;


% ------------------ Calcular métricas para cada algoritmo ----------------
% PSNR
psnr_WCLS = psnr(EstimateWCLS, v);
psnr_CLS = psnr(EstimateCLS, v);
psnr_LS = psnr(EstimateLS, v);

% IOSNR
snr_original = snr(v);
iosnr_WCLS = snr(EstimateWCLS) - snr_original;
iosnr_CLS = snr(EstimateCLS) - snr_original;
iosnr_LS = snr(EstimateLS) - snr_original;

% MAE
mae_WCLS = mean(abs(EstimateWCLS - v));
mae_CLS = mean(abs(EstimateCLS - v));
mae_LS = mean(abs(EstimateLS - v));

% SSIM
ssim_WCLS = ssim(EstimateWCLS, v);
ssim_CLS = ssim(EstimateCLS, v);
ssim_LS = ssim(EstimateLS, v);

% Mostrar resultados en consola
disp('Métricas de comparación:');
disp('-----------------------------------------');
disp(['PSNR (WCLS): ', num2str(psnr_WCLS)]);
disp(['PSNR (CLS): ', num2str(psnr_CLS)]);
disp(['PSNR (LS): ', num2str(psnr_LS)]);
disp('-----------------------------------------');
disp(['IOSNR (WCLS): ', num2str(iosnr_WCLS)]);
disp(['IOSNR (CLS): ', num2str(iosnr_CLS)]);
disp(['IOSNR (LS): ', num2str(iosnr_LS)]);
disp('-----------------------------------------');
disp(['MAE (WCLS): ', num2str(mae_WCLS)]);
disp(['MAE (CLS): ', num2str(mae_CLS)]);
disp(['MAE (LS): ', num2str(mae_LS)]);
disp('-----------------------------------------');
disp(['SSIM (WCLS): ', num2str(ssim_WCLS)]);
disp(['SSIM (CLS): ', num2str(ssim_CLS)]);
disp(['SSIM (LS): ', num2str(ssim_LS)]);

% ------------------ Graficar resultados ----------------------------------
HWnd2 = figure;
figure (HWnd2)
subplot(3,1,1)
plot(EstimateWCLS);
title('Signal restoration using the WCLS method');
subplot(3,1,2)
plot(EstimateCLS);
title('Signal restoration using the CLS method');
subplot(3,1,3);
plot(EstimateLS);
title('Signal restoration using the LS method');