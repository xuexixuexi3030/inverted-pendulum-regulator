function [design,history] = response_case(p,omega)
figdir = fullfile(fileparts(mfilename('fullpath')),'figures');
if ~isfolder(figdir)
    mkdir(figdir);
end
design = design_regulator(p,omega,p.poles);
h = design.Pi(3,2);
design.residual = (p.g*(sin(h)-h)-design.omega^2*(1-cos(h)))/p.ell;
linear = simulate_run(p,design,false,true,p.rtol,p.atol);
linearOff = simulate_run(p,design,false,false,p.rtol,p.atol);
nonlinear = simulate_run(p,design,true,true,p.rtol,p.atol);
nonlinearOff = simulate_run(p,design,true,false,p.rtol,p.atol);
design.linear = measure_run(linear,design,linearOff);
design.nonlinear = measure_run(nonlinear,design,nonlinearOff);
compact_response(figdir,design,linear,nonlinear);
history = struct('linearTime',linear.t,'linearError',linear.e,...
    'nonlinearTime',nonlinear.t,'nonlinearError',nonlinear.e,'stopped',nonlinear.stopped);

outcomes = struct2table([design.linear; design.nonlinear]);
outcomes.omega = repmat(omega,2,1);
outcomes.model = ["linear";"nonlinear"];
outcomes.tilt = repmat(abs(h),2,1);
disp(outcomes(:,{'omega','model','tilt','peakAngle','peakForce','errorAmplitude','d1OutputDifference','endTime'}))
end
