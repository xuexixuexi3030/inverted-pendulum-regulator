clear; close all; clc;
p = parameters();
design = design_regulator(p,p.frequencies(3),p.poles);
amplitudes = [0.05 0.1 0.2 0.3 0.5 0.75];
for index = 1:numel(amplitudes)
    alpha = amplitudes(index);
    response = simulate_run(p,design,true,true,p.rtol,p.atol,100,alpha);
    metrics = measure_run(response,design);
    E3amplitude(index) = struct('alpha',alpha,'stopped',response.stopped,...
        'endTime',metrics.endTime,'peakAngle',metrics.peakAngle,...
        'errorAmplitude',metrics.errorAmplitude,'relativeError',metrics.errorAmplitude/alpha);
end
disp(struct2table(E3amplitude))
