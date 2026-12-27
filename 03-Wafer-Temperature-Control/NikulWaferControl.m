function [D,S] = NikulWaferControl(showUI,stress)
% Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.
% Run NikulWaferControl for a dashboard. Use NikulWaferControl(true,true)
% for the stronger disturbance. [D,S]=NikulWaferControl(false) skips the UI.
% Synthetic radial heat model for teaching, with ideal temperature feedback.
% Coefficients are illustrative, not identified from process equipment.
if nargin < 1, showUI = true; end
if nargin < 2, stress = false; end
[t,r,A,ua] = simulateWafer(false,stress);
[~,~,B,ub] = simulateWafer(true,stress);
s1 = max(A,[],1)'-min(A,[],1)';
s3 = max(B,[],1)'-min(B,[],1)';
D = table(t,s1,s3,A(1,:)',A(end,:)',B(1,:)',B(end,:)', ...
    ua(1,:)'*100/3,ub(1,:)'*100/3,ub(2,:)'*100/3,ub(3,:)'*100/3, ...
    'VariableNames',{'Time_s','SingleSpread_C','ThreeSpread_C', ...
    'SingleCentre_C','SingleEdge_C','ThreeCentre_C','ThreeEdge_C', ...
    'Single_pct','Centre_pct','Middle_pct','Edge_pct'});
S = struct('singleFinal_C',s1(end),'threeFinal_C',s3(end), ...
    'finalSpreadReduction_pct',100*(1-s3(end)/s1(end)));
ref = [28.64511632 2.86245844;41.60037504 4.24128359];
assert(max(abs([s1(end) s3(end)]-ref(1+double(stress),:)))<1e-5, ...
    'Unexpected final spread. Update references if changing model parameters.');
if ~showUI, return; end
bg = [8 27 42]/255; white = [0.95 0.98 1]; gray = [.67 .78 .86];
gold = [1 .74 .44]; mint = [.32 .92 .8]; ink = [.15 .27 .34];
mark = 'Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.';
f = figure('Name','Wafer temperature control | Nikul Prajapati', ...
    'NumberTitle','off','Color',bg,'MenuBar','none','ToolBar','none', ...
    'Units','normalized','Position',[.05 .1 .9 .78]);
if stress, mode = 'STRESS'; other = 'Run standard'; else, mode = 'STANDARD'; other = 'Run stress'; end
label([.035 .88 .65 .08],'Wafer temperature control',20,white);
clock = label([.705 .89 .28 .055],'',12,mint);
label([.035 .815 .92 .045],'100 C target    /    Edge cooling starts at 10 s    /    Simulated data',11,gray);
map = interp1(0:6,[52 50 138;36 123 192;71 203 231;246 241 216; ...
    255 172 73;237 73 56;151 19 77]/255,linspace(0,6,256));
colormap(f,map);
axisLimit = 18 + 8*double(stress);
limits = 100+[-axisLimit axisLimit];
q = linspace(-1,1,231); [xx,yy] = meshgrid(q); R = hypot(xx,yy);
query = max(r(1),min(r(end),R)); theta = linspace(0,2*pi,301);
names = {'Single zone','Three zones'}; shades = {gold,mint};
tiles = gobjects(1,2); readings = gobjects(1,2);
for j = 1:2
    x = .025+(j-1)*.28;
    label([x+.045 .735 .23 .05],names{j},14,shades{j});
    ax = axes('Parent',f,'Position',[x .35 .265 .38],'Color',bg);
    tiles(j) = imagesc(ax,[-1 1],[-1 1],100*ones(size(R)),limits);
    set(tiles(j),'AlphaData',double(R<=1));
    axis(ax,'image'); axis(ax,'off'); hold(ax,'on');
    % Use the figure background outside the circular wafer.
    set(ax,'Color',bg);
    for v = -.8:.2:.8
        side = sqrt(1-v^2);
        plot(ax,[v v],[-side side],'Color',[.47 .55 .59],'LineWidth',.3);
        plot(ax,[-side side],[v v],'Color',[.47 .55 .59],'LineWidth',.3);
    end
    plot(ax,cos(theta),sin(theta),'Color',white,'LineWidth',1.2);
    if j == 2
        for radius = [1/3 2/3]
            plot(ax,radius*cos(theta),radius*sin(theta),'--','Color',ink,'LineWidth',1.4);
        end
    end
    readings(j) = label([x+.02 .275 .25 .065],'',12,shades{j});
end
scale = axes('Parent',f,'Position',[.065 .24 .46 .022],'Color',bg);
imagesc(scale,limits,[0 1],repmat(linspace(limits(1),limits(2),256),2,1),limits);
set(scale,'YTick',[],'XTick',[limits(1) 100 limits(2)],'XColor',gray,'FontSize',10,'Box','off');
label([.595 .735 .38 .06],'Hottest minus coolest (C)',13,white);
chart = axes('Parent',f,'Position',[.63 .40 .33 .31],'Color',bg, ...
    'XColor',gray,'YColor',gray,'GridColor',gray,'XGrid','on','YGrid','on', ...
    'XLim',[0 120],'YLim',[0 32+14*double(stress)],'NextPlot','add');
xlabel(chart,'Elapsed time (s)','Color',gray);
a = plot(chart,nan,nan,'Color',gold,'LineWidth',2.4);
b = plot(chart,nan,nan,'Color',mint,'LineWidth',2.4);
label([.597 .23 .38 .055],'Heater output   /   centre, middle, edge',10,gray);
power = label([.597 .17 .38 .055],'',13,mint);
playBtn = control(.035,.12,'Pause',@toggle);
control(.165,.12,'Replay',@replay);
control(.295,.15,other,@changeMode);
control(.455,.12,'Save CSV',@saveData);
slider = uicontrol(f,'Style','slider','Units','normalized','Position',[.605 .099 .35 .04], ...
    'Min',1,'Max',numel(t),'Value',1,'SliderStep',[1 40]/(numel(t)-1),'Callback',@seek);
label([.035 .012 .95 .048],mark,9,gray);
idx = 1; first = 1; epoch = tic;
tm = timer('ExecutionMode','fixedSpacing','Period',.06,'TimerFcn',@tick);
set(f,'DeleteFcn',@finish); drawFrame(); resumePlay();
    function h = label(pos,str,fs,colour)
        h = uicontrol(f,'Style','text','Units','normalized','Position',pos, ...
          'String',str,'FontSize',fs,'ForegroundColor',colour, ...
          'BackgroundColor',bg,'HorizontalAlignment','left','FontWeight','bold');
    end
    function h = control(left,width,str,callback)
        h = uicontrol(f,'Style','pushbutton','Units','normalized', ...
            'Position',[left .085 width .064],'String',str,'Callback',callback);
    end
    function drawFrame()
        set(tiles(1),'CData',interp1(r,A(:,idx),query));
        set(tiles(2),'CData',interp1(r,B(:,idx),query));
        set(readings(1),'String',sprintf('Spread   %.2f C',s1(idx)));
        set(readings(2),'String',sprintf('Spread   %.2f C',s3(idx)));
        set(clock,'String',sprintf('%s    /    %.1f s',mode,t(idx)));
        set(power,'String',sprintf('%.0f %%      %.0f %%      %.0f %%',100*ub(:,idx)/3));
        set(a,'XData',t(1:idx),'YData',s1(1:idx));
        set(b,'XData',t(1:idx),'YData',s3(1:idx));
        set(slider,'Value',idx); drawnow limitrate nocallbacks;
    end
    function tick(~,~)
        if ~isgraphics(f), return; end
        idx = min(numel(t),first+floor(toc(epoch)*40));
        if idx==numel(t), stop(tm); set(playBtn,'String','Replay'); end
        drawFrame();
    end
    function resumePlay()
        first = idx; epoch = tic; set(playBtn,'String','Pause'); start(tm);
    end
    function toggle(~,~)
        if strcmp(tm.Running,'on')
            stop(tm); set(playBtn,'String','Resume');
        else
            if idx==numel(t), idx=1; end
            resumePlay();
        end
    end
    function replay(~,~)
        stop(tm); idx=1; resumePlay();
    end
    function seek(src,~)
        stop(tm); idx=round(src.Value); set(playBtn,'String','Resume'); drawFrame();
    end
    function saveData(~,~)
        stop(tm); set(playBtn,'String','Resume');
        [name,folder]=uiputfile('*.csv','Export all samples',['Wafer_' mode '.csv']);
        if ~isequal(name,0), writetable(D,fullfile(folder,name)); end
    end
    function changeMode(~,~)
        stop(tm); NikulWaferControl(true,~stress); delete(f);
    end
    function finish(~,~)
        if isvalid(tm), stop(tm); delete(tm); end
    end
end

function [t,r,T,U] = simulateWafer(zoned,stress)
% 24 concentric annuli with equal radial widths. Each interface transfers
% equal and opposite heat. Annular area is proportional to 2*j-1.
dt=.25; t=(0:dt:120)'; j=(1:24)'; r=(j-.5)/24;
zone=1+floor((j-1)/8); w=2*j-1; n=numel(t);
T=100*ones(24,n); U=zeros(3,n); integralTerm=zeros(3,1);
weights=zeros(3,24);
for k=1:3
    mask=(zone==k); weights(k,mask)=w(mask)'/sum(w(mask));
end
for i=1:n
    temp=T(:,i);
    loss=.018+.008*(t(i)>=10)*(1+.55*stress)*(r.^4+.7*(zone==3));
    if zoned
        err=100-weights*temp;
    else
        err=(100-w'*temp/sum(w))*ones(3,1);
    end
    % PI feedback and back-calculation anti-windup. Output is a heating
    % rate contribution in deg C/s, limited to [0,3] in every zone.
    cmd=1.35+.24*err+integralTerm;
    U(:,i)=min(3,max(0,cmd));
    integralTerm=integralTerm+dt*(.012*err+.3*(U(:,i)-cmd));
    flux=[0;diff(temp).*j(1:end-1);0];
    if i<n
        T(:,i+1)=temp+dt*(.84*diff(flux)./w+U(zone,i)-loss.*(temp-25));
    end
end
end
