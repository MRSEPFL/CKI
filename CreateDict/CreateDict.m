%% set Pattern
FA1=37*[1*sin(pi/200*(1:200)).^0.6 ];
FA2=27*[1*sin(pi/200*(1:200)).^0.6 ];
FA=[FA1 FA2];
FA=round(FA,1);
figure(1)
plot(1:length(FA),FA,'LineWidth',2)
ylim([0,40])
xlabel('#FA index')
ylabel('FA [deg]')
ax=gca;
ax.FontSize=16
z1=[1 -1 1 -1 1 -1 1 -1];
z1=[z1 z1 z1 z1];
z1=[z1 z1 z1 z1];
z1=[z1 z1 z1 z1];
z1=[z1 z1 z1 z1];
z1=[z1 z1 z1 z1];
z=z1(1:length(FA))';

%% Parameters
load('gauss_6ms_0.1kHz.mat')
load("Asymmetric_20ms_1kHz.mat")
b1prof=getB1prof(rf.waveform,1);
Vref=0.082;
freqJ=0;
nsample=2;
readout=[1,1];
Taqu=0.00912;
Tpulse=0.01;
figure(2),plot(1:length(b1prof),b1prof,'LineWidth',2)
InvExcDelay=0.01;
RepetitionDelay=0.4;
delay2ndInv=0.4;
inv2nd=length(FA1);
fyATP=-2.52*120.3;
f0=[0 fyATP]';
CrM=[0.8 0.85 0.9 0.95:0.025:1.325 1.35:0.05:1.5 1.6 1.8 2];
T1M=[2 3 3.5:0.25:5.5 6];
T2=[0.135 0.025];
KCKM=0.1:0.02:0.5;
B1=1;
B0M=-25:1:25;
dict=zeros(length(KCKM),length(CrM),length(T1M),length(B0M),2*length(FA));
tic
FA=real([FA1' FA1'; FA2' FA2']*pi/180);
for t1i=1:length(T1M)
    T1=T1M(t1i);
for cri=1:length(CrM)
    Cr=CrM(cri);
for kcki=1:length(KCKM)
    KCK=[KCKM(kcki)] ;
    parfor b0i=1:length(B0M)
        [~,S,~]=IC_Jcoub_RF_2p_asym2_addTET1(FA,z,[T1 0.85],T2,KCK,Cr,nsample,readout,B0M(b0i),f0,freqJ,B1,b1prof,rf_topta,Taqu,Tpulse,RepetitionDelay,InvExcDelay,inv2nd,delay2ndInv);
        dict(kcki,cri,t1i,b0i,:)=(sum(S));
    end
    disp(['loop0: ',num2str(t1i),'/',num2str(length(T1M)),' <> loop1: ',num2str(cri),'/',num2str(length(CrM)),' <> loop2: ',num2str(kcki),'/',num2str(length(KCKM)),' <> Time [min]: ',num2str(toc/60)])
end
end
end
save('dict.mat','dict','KCKM','B0M','T1M','T2','B1','CrM','-v7.3');disp(['saved'])

