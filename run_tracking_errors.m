clear; close all; clc;
warning('off','MATLAB:print:ContentTypeImageSuggested');
p = parameters();
figdir = fullfile(fileparts(mfilename('fullpath')),'figures');
if ~isfolder(figdir)
    mkdir(figdir);
end

for i = 1:numel(p.frequencies)
    design = design_regulator(p,p.frequencies(i),p.poles);
    linear = simulate_run(p,design,false,true,p.rtol,p.atol);
    nonlinear = simulate_run(p,design,true,true,p.rtol,p.atol);
    history(i) = struct('linearTime',linear.t,'linearError',linear.e,...
        'nonlinearTime',nonlinear.t,'nonlinearError',nonlinear.e,'stopped',nonlinear.stopped);
end
compact_errors(figdir,p.frequencies,history);
