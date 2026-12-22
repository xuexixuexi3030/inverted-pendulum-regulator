function metrics = measure_run(response,design,comparison)
metrics.endTime = response.t(end);
metrics.stopped = response.stopped;
metrics.peakAngle = max(abs(response.x(:,3)));
metrics.peakForce = max(abs([response.u; response.leftForce(:)]));
metrics.errorAmplitude = NaN;
if ~response.stopped
    cycles = floor(150*design.omega/(2*pi));
    ssStart = 250 - cycles*2*pi/design.omega;
    t = [ssStart; response.t(response.t > ssStart)];
    e = interp1(response.t,response.e,t);
    metrics.errorAmplitude = (max(e)-min(e))/2;
end
if nargin == 3
    t = response.t(response.t <= comparison.t(end));
    on = interp1(response.t,response.x(:,[1 3]),t);
    off = interp1(comparison.t,comparison.x(:,[1 3]),t);
    metrics.d1OutputDifference = max(abs(on-off),[],1);
end
end
