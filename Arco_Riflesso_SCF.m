beta = 100;
gamma = 1000/7;

%GRAFICO DELLE FASI 

l = out.L;
Fe = out.fe;

plot(Fe,l);
grid on
xlabel('frequenza eff');
ylabel('lunghezze');
title('Grafico di Fase');
