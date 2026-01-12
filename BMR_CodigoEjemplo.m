clear;
N0=1e-5; % The noise spectral density
N=128; % Dimension of the data
Ampl=10; % The maximum value of the information

% vector magnitude

K=25; % The width of the system spread function
Alpha = 0.1; % The regularization parameter

% ------------------Formation of the information vector ---------
v=zeros(N,1);
v(30,1)=0.6*Ampl;v(45,1)=0.1*Ampl;v(90,1)=0.4*Ampl;
HWnd1 = figure;
subplot(2,1,1);
plot(v);
title('v');
%---------------------- Formation of the noise vector n ---------
Noise=randn(N,1)*sqrt(N0);
%---------------------- Formation of the system matrix S --------
%------- for the system spread function: |sin(x)/x| ---------
a=zeros(N,1);
for i=1:2*floor(K/2),
a(i+1)=abs(sin(pi*i/floor(K/2))/(pi*i/floor(K/2)));
end
a(1)=1;
HWnd2 = figure;
S=toeplitz(a);
figure(HWnd2)
mesh(S);
title('Toeplitz matrix');
%---------------------- Formation of the data vector u ----------
figure(HWnd1)
u = S*v + Noise;
subplot(2,1,2);
plot(u);
title('U');

%------- Estimation of the signal vector using the CLS algorithm—
HWnd3 = figure;
Estimate1 = zeros(N,1);
Estimate1 = inv(S'*S+Alpha*eye(N))*S'*u;
subplot(2,1,1);
plot(Estimate1);
title('CLS Estimation');

%-----------------Computing the noise covariance matrix Rn-------
Rn = N0*eye(N);

%-----------------Computing the empirical covariance matrix Rv---
R=zeros(N);
l=zeros(N,1);
for i=1:50,
l1=randn(3,1)*2;
l(floor(30+l1(1)))=6; % The random deviation of the 1st peak
l(floor(45+l1(2)))=1; % The random deviation of the 2nd peak
l(floor(90+l1(3)))=4; % The random deviation of the 3rd peak
R=(v+l)*(v+l)';
end;
Rv=R/50+0.1*eye(N);
mv=Estimate1; 

% The hypothesis of the approximation
% of the signal mean as the CLS estimate
% of the desired vector


%---- Estimation of the signal vector using the BMR algorithm—

Estimate2 = zeros(N,1);
Mu=inv(Rn);
Mv=inv(Rv);
W3=inv((S')*Mu*S+Mv)*(S')*Mu;
Estimate2 = mv + W3*(u-S*mv);
subplot(2,1,2);
plot(Estimate2);
title('BMR Estimation');