function response=simulate_run(plant,design,nonlinear,disturbanceOn,rtol,atol,distance,alpha,initialState)
if nargin<9, initialState=zeros(4,1); end
if nargin<8, alpha=1; end
x=initialState;
T=250;
step=0.01/min(max(design.omega,1),10);
if nargin<7, distance=100; end
opts=odeset('RelTol',rtol,'AbsTol',atol,'Events',@(t,x)escape(t,x,distance));
t=[]; states=[]; leftForce=[]; stopped=false;
for start=0:25:T-25
    d1=disturbanceOn*square_wave(start);
    segment=ode45(@(time,value) rhs(time,value,d1),[start start+25],x,opts);
    segmentEnd=segment.x(end);
    sampleTimes=start+(0:floor((segmentEnd-start)/step))'*step;
    sampleTimes=unique([sampleTimes(sampleTimes<segmentEnd-1e-12);segmentEnd]);
    segmentStates=deval(segment,sampleTimes).';
    x=segmentStates(end,:).';
    if start>0
        sampleTimes=sampleTimes(2:end); segmentStates=segmentStates(2:end,:);
    end
    t=[t;sampleTimes];
    states=[states;segmentStates];
    leftForce(end+1)=design.K*x+design.L*exosystem(segmentEnd,design.omega,d1,alpha).';
    if ~isempty(segment.xe)
        stopped=true; break
    end
end
d=exosystem(t,design.omega,disturbanceOn*square_wave(t),alpha);
response=struct('t',t,'x',states,'d',d,'u',states*design.K.'+d*design.L.','e',states(:,1)-d(:,2),...
    'leftForce',leftForce,'stopped',stopped);
    function dx=rhs(time,value,d1)
        signals=[d1;alpha*sin(design.omega*time);alpha*cos(design.omega*time)];
        dx=plant_rhs(value,design.K*value+design.L*signals,d1,plant,nonlinear);
    end
end
function [value,stop,direction]=escape(~,x,distance)
value=distance-abs(x(1)); stop=1; direction=-1;
end
