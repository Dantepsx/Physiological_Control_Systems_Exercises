%Creo un vettore dei tempi, con 1837 elementi perché nella variabile out il
%vettore dei tempi è lungo 1837 elementi, quindi in un tempo da 0 a 10
%secondi della simulazione Simulink devo prendere 1837 elementi in
%quell'intervallo

t = linspace(0,10,1866);
PQ = out.PQ;
plot(t,PQ(:,1));
grid on
hold on
plot(t,PQ(:,2));

xlabel('Tempo[s]');
ylabel('Pa0(t) e Q(t)');
title('Pressione e Flusso');
legend('Q(t)','Pa0');
