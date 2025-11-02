theta = 2.5;
mu = 7200;
beta = 2470;
v = 139000;
phi = 0.51;
lambda = 1430;
alpha = 7600;
ux = 8400;

x = linspace(0,5,1000); %asse dei tempi, concentrazione di glucosio

y1 = Glucose(x,lambda,alpha,phi);
y2 = Insuline(x,beta,ux,mu,theta,v);


plot(x,y1);
hold on
plot(x,y2);
grid on

