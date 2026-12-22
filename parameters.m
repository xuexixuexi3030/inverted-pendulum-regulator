function p = parameters()
M = 1;
F = 1;
L = 1;
g = 9.81;
p.M = M;
p.F = F;
p.ell = L;
p.g = g;
p.A = [0 1 0 0; 0 -F/M 0 0; 0 0 0 1; 0 F/(M*L) g/L 0];
p.B = [0; 1/M; 0; -1/(M*L)];
p.P = p.B;
p.R = ctrb(p.A,p.B);
p.poles = -[1 1.5 2 2.5];
p.frequencies = [0.1 1 10];
p.rtol = 1e-10;
p.atol = 1e-12;
end
