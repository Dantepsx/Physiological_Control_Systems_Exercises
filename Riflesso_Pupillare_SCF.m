K = 0.16; %mettere K = 2 per la patologia
D = 0.18;
tau = 0.1;
s = linspace(0,100,10000);

N = K;
DEN = [tau^3 3*tau^2 3*tau 1];

L = tf(N,DEN);

[mg,mf] = margin(L);