*Ecuaciones de balance de masa
BM1(c)..    F0*C0(c)=e=Fd('1',c)+Fd('2',c)+F('in','Disac',c);
BM2(c)..    F('in','sep',c)=e=F('out','Disac',c);
BM3(c)..    F('in','Pre',c)+F('in','eledep2',c)+Fd('3',c)=e=F('out','sep',c);
BM4(c)..    F('in','eledep1',c)=e=W('eledep2',c)+F('out','Pre',c)+Fd('3',c);
BM5(c)..    Fd('5',c)+Fd('4',c)=e=W('sep',c)+W('Pre',c);
BM6(c)..    Fd('5',c)+Fd('1',c)=e=F('in','EST',c);
BM7(c)..    Fd('2',c)+F('out','EST',c)+Fd('4',c)=e=F('in','CIU',c)+F('in','IM',c);
*Ecuaciones generales
EG1..       Gan=e=F('out','eledep1','Zn_s')*PV('Zn_s')*Conc_Zn+F('out','eledep2','Pb_s')*PV('Pb_s');
EG2..       Conc_Zn*(sum(c,F('out','eledep1',c)))=e=F('out','eledep1','Zn_s');
EG3..       (F('in','IM','Pb_s')+F('in','IM','PbS'))=l=Cant_maxPB*(sum(c,F('in','IM',c)));
*Ecuaciones de las operaciones
O1(k,c)..   F('in',k,c)+R(k,C)+G(k,c)=e=F('out',k,c)+W(k,C);
O2(k,c)..   F('out',k,c)=e=Ef(k,c)*(F('in',k,c)+R(k,C)+G(k,c));
O3(k,c)..   R(k,C)-SigmaR(k,c)*sum(cc,F('in',k,cc))=e=0;
O4(k,c)..   G(k,c)-sum(cc,(F('in',k,cc)+R(k,cc))*DeltaG(c,cc,k)*GammaG(c,k))=e=0;
O5(k)..     CostT(k)-Cost_DF(k)-Cost_Pro(k)-Cost_Transp(k)-Cost_EE(k)=e=0;
O6(k)..     Cost_DF(k)-sum(c,F('in',k,c))*CostDF(k)=e=0;
O7(k)..     Cost_Pro(k)-sum(c,R(k,c)*CostR(c))=e=0;
O8(kFD)..   Cost_Transp(kFD)-Cost_Volqueta*sum(c,F('in',kFD,c))/(Cap_vol)=e=0;
O88(kpro).. Cost_Transp(kpro)=e=0;
O9(k)..     Cost_EE(k)-CostEE*sum(c_s,G(k,c_s)/PM(c_s))*1000*96500*Vol_EE(k)*Ef_EE_inv(k)/(3600*Cot)=e=0;
O10(p,k,c)..F(p,k,c)=l=M1*y(k);
O11(k,c)..  R(k,c)=l=M1*y(k);
O12(k,c)..  G(k,c)=l=M1*y(k);
O13(k,c)..  W(k,c)=l=M1*y(k);
O14(k)..    CostT(k)=l=M*y(k);
O15(k)..    Cost_DF(k)=l=M_DF*y(k);
O16(k)..    Cost_Pro(k)=l=M_pro*y(k);
O17(k)..    Cost_Transp(k)=l=M_tr*y(k);
O18(k)..    Cost_EE(k)=l=M_elec*y(k);

*Ecuacion de las corrientes artificiales
A1(d,c)..   Fd(d,c)=l=M1*b(d);
