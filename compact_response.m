function compact_response(folder,design,linearRun,nonlinearRun)
fig=figure('Color','white','Units','centimeters','Position',[1 1 17.6 7.2],...
    'DefaultAxesFontSize',9,'DefaultAxesFontName','Arial');
panels=tiledlayout(fig,2,3,'TileSpacing','compact','Padding','compact');
runs={linearRun,nonlinearRun}; models={'Linear','Nonlinear'};
if design.omega==0.1
    timeLimits=[250 250];
elseif design.omega==1
    timeLimits=[40 40];
else
    timeLimits=[10 nonlinearRun.t(end)];
end
for row=1:2
    response=runs{row};
    selected=response.t<=timeLimits(row);
    t=response.t(selected);
    series={response.x(selected,1),response.x(selected,3),response.u(selected)};
    labels={{models{row},'Position (m)'},'Angle (rad)','Force (N)'};
    for column=1:3
        ax=nexttile(panels);
        plot(ax,t,series{column},'k-','LineWidth',0.95); hold(ax,'on');
        if column==1
            plot(ax,t,response.d(selected,2),'--','Color',[.48 .48 .48],'LineWidth',1.1);
        elseif column==3
            stairs(ax,t,response.d(selected,1),'--','Color',[.45 .45 .45],'LineWidth',0.85);
        end
        if row==1 && column~=2
            if column==1
                names={'Cart','Reference'};
            else
                names={'Control u','Disturbance d_1'};
            end
            legend(ax,names,'Location','northoutside','Orientation','horizontal',...
                'Box','off','FontSize',8);
        end
        ylabel(ax,labels{column}); xlim(ax,[0 timeLimits(row)]); grid(ax,'on');
        if row==2, xlabel(ax,'Time (s)'); end
    end
end
tag=strrep(sprintf('response_%g',design.omega),'.','p');
exportgraphics(fig,fullfile(folder,[tag '.pdf']),'ContentType','vector');
end
