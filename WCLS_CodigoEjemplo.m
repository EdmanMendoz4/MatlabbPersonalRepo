clear;
N0=1e-2; % The noise spectral density
N=128; % Dimension of the data
Ampl=10; % The maximum value of the information
% vector magnitude
K=5; % The width of the system spread function
Alpha =1; % The regularization parameter
% ------------------Formation of the information vector and its mean value----
v=zeros(N,1);
v(30,1)=0.6*Ampl; v(45,1)=0.1*Ampl; v(90,1)=0.4*Ampl;
mv=zeros(N,1);
mv(28,1)=0.6*Ampl; mv(47,1)=0.1*Ampl; mv(92,1)=0.4*Ampl;
HWnd1 = figure; % Displaying the information signal
subplot(3,1,1)
plot(mv);
title('v');
%---------------------- Formation of the noise vector n ----------------------
Noise=randn(N,1)*sqrt(N0);
subplot(3,1,2);
plot(Noise);
title('Noise');
%---------------------- Formation of the system matrix S ---------------------
%---------------------- for the system spread function: |sin(x)/x| ---------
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
figure(HWnd1)
subplot(3,1,3);
plot(S(N/2,:));
title('structure of S');
%---------------------- Formation of the data vector u -----------------------
u = S*v + Noise;
%---------------------- Formation of the weighting matrices-------------------
Mu=(1/N0)*eye(N);
b=zeros(N,1);
b(1)=2;
b(2)=-1;
Mv=toeplitz(b);
Mv(1,1)=1;
Mv(N,N)=1;
I=eye(N);
%-- Estimation of the signal vector v using the WCLS algorithm-----------
HWnd3 = figure;
figure(HWnd3)
Alpha = 0.2; % The regularization parameter
W=inv(S'*Mu*S+Alpha*Mv)*S'*Mu;
Estimate = mv+W*(u-S*mv);
subplot(3,1,1)
plot(v);
title('v');
subplot(3,1,2)
plot(u);
title('u');
subplot(3,1,3);
plot(Estimate);
title('Signal restoration using the WCLS method');