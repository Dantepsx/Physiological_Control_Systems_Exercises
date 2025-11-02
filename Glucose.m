function y = Glucose(x,lambda,alpha,phi)

    y = zeros(size(x));
     y(x >= 0 & x < phi) = 0;
     y(x > phi) = (lambda*(x(x > phi)-phi))./alpha;

end