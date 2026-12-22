clear; close all; clc;
p = parameters();
design = design_regulator(p,p.frequencies(3),p.poles);
initialState = design.Pi*exosystem(0,design.omega,square_wave(0)).';
response = simulate_run(p,design,true,true,p.rtol,p.atol,100,1,initialState);
E3orbit = struct('initialState',initialState,'stopped',response.stopped,...
    'endTime',response.t(end),'endPosition',response.x(end,1));
disp(E3orbit)
