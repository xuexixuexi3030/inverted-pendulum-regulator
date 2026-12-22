clear; close all; clc;
p = parameters();
design = design_regulator(p,p.frequencies(2),p.poles);
amplitudes = [0.25 0.5 1 2];
for index = 1:numel(amplitudes)
    alpha = amplitudes(index);
    response = simulate_run(p,design,true,true,p.rtol,p.atol,100,alpha);
    metrics = measure_run(response,design);
    E1(index) = struct('alpha',alpha,'errorAmplitude',metrics.errorAmplitude,...
        'cubicRatio',metrics.errorAmplitude/alpha^3);
end
disp(struct2table(E1))
