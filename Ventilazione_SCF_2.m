Tc = 0.001;
Q = out.data(:,1);
Pa0 = out.data(:,2);
V = out.data(:,3);
n = size(Q);
t = linspace(0,10,n(1));

plot(t,Q,'r');
grid on
hold on
plot(t,Pa0,'b');
hold on
plot(t,V,'y', LineWidth = 2);

