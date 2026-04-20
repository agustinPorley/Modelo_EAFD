$ title Diseño del proceso de valorizacion del residuo de aceria 

* Hoy 22/04/2025

sets c componentes /Zn_s, Pb_s, Fe_s, OtherM_s, MKLN, NaOH, NaOH12M, Na2SiO3, water, sludge, Zn_ac, Pb_ac, Fe_ac, Na2S, PbS/
     p puerto /in, out/
     kk procesos /Est,Disac, sep, eledep1, CIU, IM,Pre, eledep2/
     kFD(kk) final disposal /CIU, IM/
     kpro(kk) procesos posibles /Est, Disac, sep, eledep1,Pre, eledep2/
     kele(kk) procesos electroquimicos /eledep1, eledep2/
     d corrientes extras /1*5/ 
     cacu(c) componentes en fase acuosa/MKLN, NaOH, NaOH12M, Na2SiO3, water,Zn_ac, Pb_ac, Fe_ac, Na2S/
     c_s(c)  Componentes en estado solido/Zn_s, Pb_s, Fe_s, OtherM_s, sludge, PbS/
     alias(k,kk)
     alias(c,cc);


Parameter
Epsilon Parametros para analisis de sensibilidad 
/0/
C0(c) Concentracion de componentes en el polvo de aceria %masico
/Zn_s                    0.315
 Pb_s                    0.019   
 Fe_s                    0.202/;
C0('OtherM_s')= 1-C0('Zn_s')-C0('Pb_s')-C0('Fe_s');
Parameter
F0 Flujo de lodo mensual tonelada-mes
/100/
CostDF(k) Costo por tonelada de producto del destino final (USD-ton)
/CIU    232
* actualizado 09-2024
 IM     83.6/
* Es en realidad 3448 pesos por toneladas usando 41.25 $/USD queda 83.6 

CostEE Costo de la electricidad ($-KWh)
/2.082/
* actualizado 19092024 -----> valle grandes consumidores
Cot cotizacion del dolar
/41.25/
CostR(c) Costo unitario de reactivo por tonelada (USD-ton)
/NaOH               1067
*Actualizado 19/09/2024
 MKLN               81
 NaOH12M            146
 Na2SiO3            720
 Na2S               700
 /
* Costo transporte 
Cost_Volqueta   Costo por volqueta  (USD-ton)
/96.97/
* $4000 por viaje Gerdau a CIU por 14 ton  ---> USD 96.97 Acualizado 11/09/2024
Cap_vol    Capacidad de la volqueta (ton)
/14/
Ro(k)    Densidad del producto a la entrada del sistema de disposicion final (Kg-m3)
/CIU    1200
 IM     1200/
Roc(c) Densidad del compuesto
/Zn_s                    1200
 Pb_s                    1200   
 Fe_s                    1200
 OtherM_s                1200
 NaOH                    1000
 MKLN                    1000
 NaOH12M                 1000
 Na2SiO3                 1000
 water                   1000
 sludge                  2500
 Zn_ac                   1000             
 Pb_ac                   1000
 Fe_ac                   1000
 Na2S                    1000
 PbS                     1000/
Ef_EE_inv(k) Eficiencia energetica del proceso
/eledep1  1.428
eledep2   1.428
/
Vol_EE(k) Voltaje del proceso
/eledep1   3
eledep2   3
/
* Verificar voltaje...
PM(c) Peso molecular
/Zn_s               65.38
 Pb_s               207.2  
 Fe_s               55.845
 OtherM_s           207.2  
* No lo se asumo el mas pesado - Igual no afecta en los calculos economicos.
 NaOH               40
 water              18
 sludge             207.2
* No lo se asumo el mas pesado - Igual no afecta en los calculos economicos.
 Zn_ac              65.38
 Pb_ac              207.2 
 Fe_ac              55.845
 Na2S               78
 PbS                239.3/

PV(c) precio de venta
/Zn_s               3300
 Pb_s               2055 /
*Precios extraidos de https://www.lme.com/Metals/Non-ferrous/LME-Zinc#Summary
*https://www.lme.com/Metals/Non-ferrous/LME-Lead#Summary
 
Cant_maxPB cantidad maxima de Pb en el residuo
/0.001/;
* Decreto 182/013 maximo un 0.01% de compomente muy toxico (el plomo)
Parameter
M parametro Big-M
M1 parametro Big-M
M_DF parametro Big-M
M_tr
M_pro
M_elec;
M1=F0*11;
M_DF=F0*CostDF('CIU');
M_tr=Cost_Volqueta*F0/Cap_Vol;
M_pro=M1*CostR('NaOH');
M_elec=F0*CostEE*1000*96500*Vol_EE('eledep1');
M=M_DF+M_tr+M_pro+M_elec;

;
Table Ef(k,c) eficiencia de retencion del proceso (%)
        Zn_s   Pb_s  Fe_s  OtherM_s  MKLN  NaOH    NaOH12M     Na2SiO3  Water  sludge   Zn_ac   Pb_ac   Fe_ac   Na2S    PbS
Est        1      1     1       1     1      1           1           1      1       1       1       1       1      1      1
Disac      1      1     1       1     1      1           1           1      1       1       1       1       1      1      1
eledep1    1      1     1       1     0      0           0           0      0       1       0       0       0      0      0
sep        0      0     0       0     0      1           1           1      1       1       1       1       1      1      0         
Pre        0      0     0       0     0      1           1           1      1       1       1       1       1      1      0         
eledep2    1      1     1       1     0      0           0           0      0       1       0       0       0      0      0
;
Table SigmaR(k,c) reactivos necesarios para el proceso (%)
         MKLN      NaOH    NaOH12M     Na2SiO3     Na2S     water
Est      0.5                 0.111          0.189               0.5                     
Disac               0.54                                        10            
Pre                                                   0.05  
* Solo coloco lo que consumo de soda
* Actualizado con info de mayra Es correcta (19/09/2024)   
;
Table DeltaG(c,cc,kk)   Conversion en base del componenente cc de la etapa k
                  Disac      eledep1    Est     Pre     eledep2
Zn_ac.Zn_s        0.5928        0         0       0         0        
Pb_ac.Pb_s        0.3963        0         0       0         0        
Zn_s.Zn_s         0.5928        0         1       0         0        
Pb_s.Pb_s         0.3963        0         0       0         0
*Dato de mayra        
Zn_s.Zn_ac         0            0.8       0       0         0                 
Pb_s.Pb_ac         0            0.8       0       0         1        
Zn_ac.Zn_ac        0            0.8       0       0         0        
Pb_ac.Pb_ac        0            0.8       0       1         1        
sludge.Zn_s        0            0         1       0         0        
sludge.Pb_s        0            0         1       0         0        
sludge.Fe_s        0            0         1       0         0                 
sludge.OtherM_s    0            0         1       0         0        
sludge.MKLN        0            0         1       0         0        
sludge.NaOH12M     0            0         1       0         0                
sludge.Na2SiO3     0            0         1       0         0                
sludge.water       0            0         1       0         0        
Fe_s.Fe_s          0            0         1       0         0        
OtherM_s.OtherM_s  0            0         1       0         0        
MKLN.MKLN          0            0         1       0         0
NaOH12M.NaOH12M    0            0         1       0         0        
Na2SiO3.Na2SiO3    0            0         1       0         0        
PbS.PbS            0            0         1       0         0        
water.water        0            0         1       0         0       
sludge.PbS         0            0         1       0         0        
PbS.Pb_ac          0            0         0       1         0        
PbS.Na2S           0            0         0       0.05      0     
Na2S.Na2S          0            0         0       1         0
NaOH.NaOH          1            0         0       0         0       
*Dato mayra 0.54 ton de NaOH consumida por ton de polvo -- 0.54/3.5 =  tonNaOH consumidas por tonNaOH suministradas
*Agreagar agua.. 0.5 de la cantidad de entrada de polvo....

;

Table GammaG(c,k) Coeficiente que indica si se genera o consume el componente c en la etapa k
            Disac    eledep1     Est    Pre   eledep2 
Zn_s        -1          1          -1     0         0
Zn_ac        1          -1          0     0         0
Pb_s        -1          1          -1     0         1
Pb_ac        1          -1          0     -1        -1
sludge       0          0           1     0          0          
Fe_s         0          0         -1      0         0         
water        0          0         -1      0         0 
OtherM_s     0          0         -1      0         0
MKLN         0          0         -1      0         0
NaOH12M      0          0         -1      0         0
Na2SiO3      0          0         -1      0         0
Na2S         0          0          0      -1         0 
PbS          0          0          -1     1         0
NaOH         -1         0          0      0         0
;

Binary variable
y(k)         1 se el proceso elegido es k o 0 si es otro;
Binary variable
b(d)         1 se elige la disyuncion d;

VARIABLES
F_0(c)            Flujo del compeusto c en la corriente de entrada al sistema 
F(p,k,c)          Flujo del compuesto c en la corriente con posicion p de la etapa kpro
Fd(d,c)           Flujos de conexion extra necesarios 
R(k,c)            Flujo del compuesto c en la corriente de reactivos de la etapa k
W(k,c)            Flujo del compuesto c en la corriente de descarte de la etapa k
g(k,c)            Flujo generado del compuesto c en el proceso k
CostT(k)          Costo total del proceso k
Cost_Pro(k)    Costo mensual de la etapa kpro (USD-mes)
Cost_DF(k)      Costo mensual del destino final kDF (USD-mes)
Cost_Transp(k)  Costo de transporte al destino kDF (USD-mes)
Cost_EE(k)     Costo energetico (USD-mes)
Gan               Ganancia
CT                Costo total USD-d
ConcPb            Concentracion de plomo a la salida
Conc_Zn
; 


positive variable F, R, W, F_0,Fd,Cost_Pro,Cost_DF, Cost_Transp,Cost_EE,Gan, ConcPb, Conc_Zn,CostT,Cost_Pro;
Equations
*Balanes de masa
BM1(c)
BM2(c)
BM3(c)
BM4(c)
BM5(c)
BM6(c)
BM7(c)
*Ecuaciones generales
EG1
EG2
EG3
*Ecuaciones de las operaciones
O1(k,c)
O2(k,c)
O3(k,c)
O4(k,c)
O5(k)
O6(k)
O7(k)
O8(kFD)
O88(kpro)
O9(k)
O10(p,k,c)
O11(k,c)
O12(k,c)
O13(k,c)
O14(k)
O15(k)
O16(k)
O17(k)
O18(k)


*Ecuacion de las corrientes artificiales
A1(d,c)
*Funcion objetivo
FO
*Restricciones logica
L1
L2
L3
L4
L5
L6
L7
L8
L9
*Restriccion para controlar el objetivo y hacer analisis
RCT
;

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
*Funcion objetivo
FO.. CT*F0=e=Gan-sum(k,CostT(k)*y(k));
*Restricciones logicas
L1..        y('disac')+b('1')+b('2')=e=1;
L2..        y('eledep2')+y('Pre')+b('3')=e=y('disac');
L3..        y('sep')=e=y('disac');
L4..        1-y('sep')+b('4')+b('5')=g=1;
L5..        1-b('5')+y('EST')=g=1;
L6..        1-b('1')+y('EST')=g=1;
L7..        1-b('4')-b('2')-y('EST')+y('CIU')+y('IM')=g=1;
L8..        y('CIU')+y('IM')=e=1;
L9..        y('disac')=e=y('eledep1');
*Restriccion para controlar el objetivo y hacer analisis
RCT..       CT=l=Epsilon;

MODEL Costo /ALL/;
*option MINLP=scip;
Solve Costo using MINLP maximazing CT;

display C0
F.l
W.l;


