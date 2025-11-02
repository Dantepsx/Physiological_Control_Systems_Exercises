L = 0.01;
R = 1;
C = 0.1;
N = 1001;
p = 100;
u = ones(1,N);
t = 0:0.001:1;
y = out.signal;
y = y(1:end-4);
e = out.error;

U = zeros(N,p);

 for i = 1:p
      U(i:end,i) = u(1:end-i+1);
 end

% U(i:end-i+1,i) = u(1:end-i+1);
%h = pinv(U)*y

h = pinv(U)*y;
grid on
plot(h);

  