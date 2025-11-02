function y = Insuline(x,beta,ux,mu,theta,v)
    
    y((x >= 0) & (x <= theta)) = (beta*x((x >= 0) & (x <= theta))-ux)./(-v*x((x >= 0) & (x <= theta)));
    y(x > theta) = ((beta*x(x > theta)-ux) + mu*(x(x > theta) - theta))./(-v*x(x > theta));

end
    