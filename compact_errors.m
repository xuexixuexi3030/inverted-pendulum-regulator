function compact_errors(folder,frequencies,histories)
fig=figure('Color','white','Units','centimeters','Position',[1 1 17.6 4.8],...
    'DefaultAxesFontSize',9,'DefaultAxesFontName','Arial');
panels=tiledlayout(fig,1,3,'TileSpacing','compact','Padding','compact');
for index=1:numel(frequencies)
    history=histories(index);
    ax=nexttile(panels);
    linearMagnitude=abs(history.linearError);
    nonlinearMagnitude=abs(history.nonlinearError);
    if frequencies(index)>=1
        period=2*pi/frequencies(index);
        linearMagnitude=movmax(linearMagnitude,[period 0],'SamplePoints',history.linearTime);
        nonlinearMagnitude=movmax(nonlinearMagnitude,[period 0],'SamplePoints',history.nonlinearTime);
    end
    semilogy(ax,history.linearTime,max(linearMagnitude,1e-14),'k-','LineWidth',.7);
    hold(ax,'on');
    semilogy(ax,history.nonlinearTime,max(nonlinearMagnitude,1e-14),'--',...
        'Color',[.44 .44 .44],'LineWidth',1);
    if history.stopped
        semilogy(ax,history.nonlinearTime(end),nonlinearMagnitude(end),'ko','MarkerSize',4);
    end
    grid(ax,'on'); xlim(ax,[0 250]); xlabel(ax,'Time (s)');
    title(ax,sprintf('%g rad/s',frequencies(index)),'FontWeight','normal');
    if index==1, ylabel(ax,'|Position error| (m)'); end
end
exportgraphics(fig,fullfile(folder,'tracking_errors.pdf'),'ContentType','vector');
end
