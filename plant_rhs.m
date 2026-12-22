function dx=plant_rhs(x,u,d1,plant,nonlinear)
if nonlinear
    cartAcceleration=(u+d1-plant.F*x(2))/plant.M;
    dx=[x(2);cartAcceleration;x(4);(plant.g*sin(x(3))-cartAcceleration*cos(x(3)))/plant.ell];
else
    dx=plant.A*x+plant.B*u+plant.P*d1;
end
end
