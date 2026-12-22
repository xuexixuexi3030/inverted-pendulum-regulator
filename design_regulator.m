function design = design_regulator(plant,omega,poles)
A = plant.A;
coefficients = poly(poles);
polyA = eye(4);
for j = 2:5
    polyA = polyA*A + coefficients(j)*eye(4);
end
K = -([0 0 0 1]/plant.R)*polyA;
h = -omega^2/(plant.g + plant.ell*omega^2);
Pi = [0 1 0; 0 0 omega; 0 h 0; 0 0 h*omega];
Gamma = [-1 -plant.M*omega^2 plant.F*omega];

design.omega = omega;
design.K = K;
design.eigClosed = sort(eig(A + plant.B*K)).';
design.Pi = Pi;
design.Gamma = Gamma;
design.L = Gamma - K*Pi;
end
