clear; close all; clc;
p = parameters();

for i = 1:numel(p.frequencies)
    design = design_regulator(p,p.frequencies(i),p.poles);
    h = design.Pi(3,2);
    design.residual = (p.g*(sin(h)-h)-design.omega^2*(1-cos(h)))/p.ell;
    cases(i) = design;
end
disp([cases(1).K; cases(1).eigClosed])
disp(table(p.frequencies',vertcat(cases.Gamma),vertcat(cases.L),[cases.residual]',...
    'VariableNames',{'omega','Gamma','Ld','residual'}))
