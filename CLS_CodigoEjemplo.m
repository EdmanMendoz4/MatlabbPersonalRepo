clear;
N0=0.001; % The noise spectral density
N=128; % Dimension of the data
Ampl=10; % The maximum value of the information
% vector magnitude
K=10; % The width of the system spread function
% ------------------Formation of the information vector--------------------
v=zeros(N,1);
v(30,1)=0.6*Ampl; v(45,1)=0.1*Ampl; v(90,1)=0.4*Ampl;
HWnd1 = figure; % Displaying the information signal
subplot(2,1,1)
plot(v);
title('v');
%---------------------- Formation of the noise vector n -------------------
Noise=randn(N,1)*sqrt(N0);
subplot(2,1,2)
plot(Noise);
title('Noise');
%---------------------- Formation of the system matrix S ------------------
%---------------------- for the system spread function: |sin(x)/x| ------
a=zeros(N,1);
for i=1:2*floor(K/2),
 a(i+1)=abs(sin(pi*i/floor(K/2))/(pi*i/floor(K/2)));
end
a(1)=1
HWnd2 = figure;
S=toeplitz(a);
figure(HWnd2)
mesh(S);
title('Toeplitz matrix');
%---------------------- Formation of the data vector u --------------------
HWnd3 = figure;
figure(HWnd3)
u = S*v + Noise;
subplot(3,1,1);
plot(u);
title('U');
%------------ Estimation of the signal vector v using the LS algorithm-----
Estimate = inv((S')*S)*(S')*u;
subplot(3,1,2);
plot(Estimate);
title('Estimation using the LS method');
%------------ Estimation of the signal vector v using the CLS algorithm----
Estimate=zeros(N);
Alpha=0.001;
Estimate=inv(S'*S+Alpha*eye(N))*S'*u;
subplot(3,1,3);
plot(Estimate);
title('Estimation using the CLS method');
%--- Formation of the degraded system matrix S (with two zero columns)-----
HWnd4 = figure;
figure(HWnd4)
S(:,65)=1e-3;
S(:,85)=1e-3;
u = S*v + Noise;
subplot(3,1,1);
plot(u);
title('U, degraded S with the zero columns');
%--Estimation of the signal vector v using the LS algorithm for the degraded system--
Estimate = inv((S')*S)*(S')*u;
subplot(3,1,2);
plot(Estimate);
title('LS Estimate: S has the zero columns');
%-Estimation of the signal vector v using the CLS algorithm for the degraded system
Estimate=zeros(N);
Alpha=1;
Estimate=inv(S'*S+Alpha*eye(N))*S'*u;
subplot(3,1,3);
plot(Estimate);
title('CLS Estimate: S has the zero columns');
