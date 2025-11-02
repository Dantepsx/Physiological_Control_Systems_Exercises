
t = 0:0.001:20;
f = 0:2:20;
G = zeros(size(f)); %vettore che conterrà i guadagni alle varie frequenze 
num = 1;
den = [0.001 0.1 1];
H = tf(num,den);

for i = 1:size(f,2)

    x = sin(f(i)*t);
    [y, ~] = lsim(H, x, t);
    
    Ampx = (max(x)-min(x))/2;
    Ampy = (max(y)-min(y))/2;

    G(i) =Ampy/Ampx;
    
end

grid on
plot(G);