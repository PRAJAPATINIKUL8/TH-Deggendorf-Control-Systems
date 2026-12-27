function varargout = NikulSmartCooling(showUI,stress)
% Learning-based rack cooling | Nikul Prajapati
% NikulSmartCooling opens the dashboard. Use [D,S] = NikulSmartCooling(false) for data
% and summary, or [D,S] = NikulSmartCooling(false,true) for the stress case.
% Deterministic teaching model. All inputs are synthetic, in the units shown.
% No connection to hardware. MATLAB only. See simulateCase below for equations.
if nargin<1, showUI=true; end
if nargin<2, stress=false; end
[D,S] = simulateCase(stress);
if nargout>0, varargout{1}=D; end
if nargout>1, varargout{2}=S; end
if ~showUI, return; end
t=D{:,1}; n=height(D); k=1; duration=22;
bg=[.038 .074 .125]; panel=[.072 .129 .202]; well=[.04 .085 .14];
white=[.94 .97 1]; gray=[.65 .75 .85]; mint=[.24 .88 .73]; amber=[1 .68 .32];
red=[1 .38 .4]; blue=[.34 .72 1]; steel=[.22 .32 .43]; accent=mint;
scr=get(groot,'ScreenSize'); sc=min([.965 .93*scr(3)/1080 .86*scr(4)/680]);
fs=max(.58,sc);
fig=figure('Name','Nikul Prajapati | Learning-based rack cooling','NumberTitle','off', ...
    'WindowStyle','normal','MenuBar','none','ToolBar','none','Color',bg, ...
    'Units','pixels','Position',[44 14 1080*sc 680*sc]);
if nargout>2, varargout{3}=fig; end
ax=axes('Parent',fig,'Position',[0 0 1 1],'Visible','off','XLim',[0 1080], ...
    'YLim',[0 680],'NextPlot','add','SortMethod','childorder');
txt(29,654,'NIKUL PRAJAPATI     /     DATA CENTRE LAB      01  /  05',10,accent,'bold');
txt(28,614,'Learning-based rack cooling',20,white,'bold');
clockText=txt(1028,650,'',12,white,'bold'); set(clockText,'HorizontalAlignment','right');
state=txt(1028,615,'',12,accent,'bold'); set(state,'HorizontalAlignment','right');
rect(26,306,618,277,panel); rect(657,306,397,277,panel);
txt(44,562,'RACK INLETS     /     SIX INDEPENDENT FAN BANKS',10,gray,'bold');
titles={'HOTTEST INLET   /   LEARNED VS FIXED','FAN ENERGY SO FAR   /   LEARNED VS FIXED','FAN ENERGY REDUCTION','TIME ABOVE 28 C   /   ANY RACK'};
values=gobjects(1,4);
for row=1:4
    yy=562-65*(row-1);
    txt(680,yy,titles{row},9,gray,'bold');
    values(row)=txt(680,yy-28,'',15,white,'bold');
    if row<4, rect(679,yy-46,352,1,steel); end
end
faces=gobjects(1,6); spin=faces; readout=faces; pct=faces;
for rack=1:6
    xx=90+98*(rack-1);
    rect(xx-41,350,82,185,well);
    faces(rack)=rect(xx-33,405,66,119,blue);
    for slot=1:6
        rect(xx-28,410+19*(slot-1),56,13,panel);
        disk(xx+21,416+19*(slot-1),2,mint);
        rect(xx-22,415+19*(slot-1),24,2,steel);
    end
    disk(xx,378,21,steel); disk(xx,378,18,bg);
    spin(rack)=wire([xx xx],[361 395],white,3);
    readout(rack)=txt(xx-30,333,'',10,white,'bold');
    pct(rack)=txt(xx+20,379,'',7,gray,'normal');
end
% Traces use simulated time. Rendering skips frames on slow clients.
traces=gobjects(2,2); heads=gobjects(2,2);
A={[D.Peak_C D.FixedPeak_C],[D.Fan_kW D.FixedFan_kW]}; cap={'Maximum rack temperature  /  C','Fan electricity demand  /  kW'}; keys={'Learned control','Fixed speed';'Learned control','Fixed speed'};
for col=1:2
    x0=26+520*(col-1);
    rect(x0,75,508,217,panel);
    txt(x0+18,270,cap{col},11,white,'bold');
    yy=A{col}; lo=min(yy(:)); hi=max(yy(:)); margin=max(.08*(hi-lo),.02);
    chart=axes('Parent',fig,'Units','normalized','Position',[(x0+56)/1080 110/680 429/1080 123/680], ...
        'XLim',[0 t(end)],'YLim',[lo-margin hi+margin],'Color',well,'FontSize',8.5*fs, ...
        'XColor',gray,'YColor',gray,'XGrid','on','YGrid','on','NextPlot','add','Box','off');
    colors=[accent;amber];
    for lineNo=1:2
        clr=colors(lineNo,:);
        traces(col,lineNo)=line(chart,NaN,NaN,'Color',clr,'LineWidth',1.8);
        if lineNo==2, set(traces(col,lineNo),'LineStyle','--'); end
        heads(col,lineNo)=line(chart,NaN,NaN,'Color',clr,'Marker','.','MarkerSize',14);
        txt(x0+18+(lineNo-1)*223,249,keys{col,lineNo},9,clr,'bold');
    end
    txt(x0+401,86,'Time (s)',8,gray,'normal');
end
btn=button(26,109,'Pause',@toggle);
button(145,102,'Replay',@replay);
button(257,121,'Save CSV',@saveData);
if stress, next='Run standard'; else, next='Run stress test'; end
button(388,174,next,@switchCase);
txt(594,38,'Time',10,gray,'bold');
slider=uicontrol(fig,'Style','slider','Units','normalized','Position',[650/1080 25/680 397/1080 24/680], ...
    'Min',1,'Max',n,'Value',1,'SliderStep',[1 max(1,round(n/10))]/(n-1),'Callback',@seek);
tm=timer('Name','NikulSmartCooling','ExecutionMode','fixedSpacing','Period',.05,'TimerFcn',@tick);
set(fig,'DeleteFcn',@finish);
startAt=1; origin=tic;
renderFrame(); drawnow;
if isgraphics(fig), play(); end
    function renderFrame()
        if stress, mode='STRESS'; else, mode='STANDARD'; end
        set(clockText,'String',sprintf('%s    /    %.2f s',mode,t(k)));
        set(slider,'Value',k);
        for ri=1:6
            cx0=90+98*(ri-1); deg=D{k,9+ri}; speed=D{k,15+ri};
            heat=min(1,max(0,(deg-22)/6));
            set(faces(ri),'FaceColor',blue*(1-heat)+red*heat);
            theta=D.Time_s(k)*.18*speed+[0 pi/2 pi 3*pi/2];
            set(spin(ri),'XData',cx0+reshape([zeros(1,4);15*cos(theta);nan(1,4)],1,[]), ...
                'YData',378+reshape([zeros(1,4);15*sin(theta);nan(1,4)],1,[]));
            set(readout(ri),'String',sprintf('%.1f C',deg));
            set(pct(ri),'String',sprintf('%.0f',100*speed));
        end
        statusColor=mint; msg='Cooling regulated';
        if D.Peak_C(k)>28, statusColor=red; msg='Hot inlet detected'; end
        val={sprintf('%.2f  /  %.2f C',D.Peak_C(k),D.FixedPeak_C(k)), ...
            sprintf('%.3f  /  %.3f kWh',D.Fan_kWh(k),D.FixedFan_kWh(k)), ...
            sprintf('%.1f %%',D.Saving_pct(k)),sprintf('%.0f s',D.Hot_s(k))};
        set(state,'String',msg,'Color',statusColor);
        for ii=1:4, set(values(ii),'String',val{ii}); end
        for cc=1:2
            for jj=1:2
                set(traces(cc,jj),'XData',t(1:k),'YData',A{cc}(1:k,jj));
                set(heads(cc,jj),'XData',t(k),'YData',A{cc}(k,jj));
            end
        end
        drawnow limitrate nocallbacks;
    end
    function tick(~,~)
        if ~isgraphics(fig), return; end
        k=min(n,startAt+round((n-1)*toc(origin)/duration));
        if k==n, stop(tm); set(btn,'String','Play'); end
        renderFrame();
    end
    function play()
        startAt=k; origin=tic; set(btn,'String','Pause'); start(tm);
    end
    function toggle(~,~)
        if strcmp(tm.Running,'on')
            stop(tm); set(btn,'String','Resume');
        else
            if k==n, k=1; end
            play();
        end
    end
    function replay(~,~)
        stop(tm); k=1; play();
    end
    function seek(src,~)
        stop(tm); k=round(src.Value); set(btn,'String','Play'); renderFrame();
    end
    function switchCase(~,~)
        stop(tm); NikulSmartCooling(true,~stress); delete(fig);
    end
    function saveData(~,~)
        stop(tm); set(btn,'String','Play');
        if stress, suffix='_Stress'; else, suffix='_Standard'; end
        [fn,folder]=uiputfile('*.csv','Save full time series',['NikulSmartCooling' suffix '.csv']);
        if ~isequal(fn,0), writetable(D,fullfile(folder,fn)); end
    end
    function finish(~,~)
        if isvalid(tm), stop(tm); delete(tm); end
    end
    function h=button(bx,bw,str,cb)
        h=uicontrol(fig,'Style','pushbutton','Units','normalized','Position',[bx/1080 17/680 bw/1080 39/680], ...
          'String',str,'Callback',cb,'FontWeight','bold','FontSize',10*fs);
    end
    function h=txt(tx,ty,str,sz,clr0,wt)
        h=text(ax,tx,ty,str,'Interpreter','none','FontSize',sz*fs,'Color',clr0,'FontWeight',wt);
    end
    function h=rect(rx,ry,rw,rh,fc)
        h=rectangle('Parent',ax,'Position',[rx ry rw rh],'FaceColor',fc,'EdgeColor','none');
    end
    function h=disk(cx,cy,rad,fc)
        h=rect(cx-rad,cy-rad,rad*2,rad*2,fc); set(h,'Curvature',[1 1]);
    end
    function h=wire(wx,wy,clr1,lw)
        h=line(ax,wx,wy,'LineWidth',lw,'Color',clr1);
    end
end

function [D,S]=simulateCase(stress)
% Fit temperature increments using independent synthetic calibration points.
% Thermal capacity 90 kJ/K per rack, supply 16 C. Fan power follows u^3.
% Enumerate speeds and use a 60 s forecast at constant current heat load.
dt=2; t=(0:dt:900)'; n=numel(t); gridU=.30:.025:1;
[a,b,c]=ndgrid(19:2:35,6:3:33,.3:.1:1);
X=[ones(numel(a),1),b(:),c(:).*(a(:)-16)];
delta=dt/90*(b(:)-2.8*c(:).*(a(:)-16))+.012*sin((1:numel(a))');
coef=X\delta;
Q=14+4*sin(t/95+(1:6))+(t>=230 & t<610)*[6 9 10 5 7 11];
Q=Q+stress*(t>=390 & t<640)*[14 5 2 14 9 12];
T=24*ones(n,6); F=T; U=zeros(n,6); fixed=.90;
for i=1:n
    pred=repmat(T(i,:)',1,numel(gridU));
    for step=1:round(60/dt)
        pred=pred+coef(1)+coef(2)*Q(i,:)'+coef(3)*(pred-16).*gridU;
    end
    % Select lowest feasible fan setting, going to full speed if necessary.
    [ok,idx]=max(pred<=26.5,[],2); idx(~ok)=numel(gridU);
    U(i,:)=gridU(idx);
    if i<n
        T(i+1,:)=T(i,:)+dt/90*(Q(i,:)-2.8*U(i,:).*(T(i,:)-16));
        F(i+1,:)=F(i,:)+dt/90*(Q(i,:)-2.8*fixed*(F(i,:)-16));
    end
end
p=1.2*sum(U.^3,2); pf=1.2*6*fixed^3*ones(n,1);
e=[0;cumsum(p(1:end-1))]*dt/3600; ef=t*pf(1)/3600;
peak=max(T,[],2); hot=[0;cumsum(peak(1:end-1)>28)]*dt;
D=table(t,peak,max(F,[],2),p,pf,e,ef,100*(ef-e)./max(ef,eps),hot, ...
 'VariableNames',{'Time_s','Peak_C','FixedPeak_C','Fan_kW','FixedFan_kW','Fan_kWh','FixedFan_kWh','Saving_pct','Hot_s'});
for j=1:6, D.(sprintf('Rack%d_C',j))=T(:,j); end
for j=1:6, D.(sprintf('Fan%d_fraction',j))=U(:,j); end
for j=1:6, D.(sprintf('Heat%d_kW',j))=Q(:,j); end
S=struct('fanSaving_pct',D.Saving_pct(end),'peak_C',max(peak),'fixedPeak_C',max(D.FixedPeak_C),'hot_s',hot(end));
end
