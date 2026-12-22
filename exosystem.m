function d=exosystem(t,omega,disturbance,alpha)
if nargin<4, alpha=1; end
t=t(:); d=[disturbance+zeros(size(t)),alpha*sin(omega*t),alpha*cos(omega*t)];
end
