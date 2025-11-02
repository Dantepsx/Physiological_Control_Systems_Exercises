clear 
clc

J = 0.1;
k = 50;
B = 2;
tau = 1/300;
eta = 5;
beta = 100;
Mx = 5;
TD = 0.02;

A = [0 1 0;
    0 0 1;
    0 -k/J -k/B];

Bm = [0;
    0;
    -k/(B*J)];

Ccap = [beta/eta beta*tau 0];

z0 = inv(A+Bm*Ccap)*(Bm*Mx);

y0 = Ccap*z0;

Matdin = [-1/tau beta/(eta*tau) beta 0;
    0 0 1 0;
    0 0 0 1;
    -k/(B*J) 0 -k/J -k/B]; %Matrice dinamica del sistema

lambda = eig(Matdin);

disp(lambda);

num1 = [1];
den1 = [0.2/50 0.1 2 0];
F1 = tf(num1,den1);

num2 = [1/300 1/5];
den2 = [1/300 1];
F2 = tf(num2,den2);

L = F1*beta*F2;
%margin(L);
hold on
nyquist(L);


%num = [beta*tau beta/eta];
%den = [(B*J*tau)/k J*tau+(B*J)/k B*tau+J B];

%L = tf(num,den);

%margin(L);
%nyquist(L);
