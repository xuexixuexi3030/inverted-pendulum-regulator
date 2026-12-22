clear; close all; clc;
p = parameters();
scales = [0.75 1.25];
for i = 1:numel(scales)
    design = design_regulator(p,p.frequencies(3),scales(i)*p.poles);
    response = simulate_run(p,design,true,true,p.rtol,p.atol);
    metrics = measure_run(response,design);
    sensitivity(i) = struct('scale',scales(i),'endTime',metrics.endTime,...
        'peakAngle',metrics.peakAngle,'peakForce',metrics.peakForce);
end
disp(struct2table(sensitivity))
