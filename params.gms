Parameter
Epsilon Parametros para analisis de sensibilidad /0/;

Parameter
C0(c) Concentracion de componentes en el polvo de aceria %masico
/Zn_s                    0.315
 Pb_s                    0.019   
 Fe_s                    0.202/;
C0('OtherM_s') = 1 - C0('Zn_s') - C0('Pb_s') - C0('Fe_s');

Parameter
F0 Flujo de lodo mensual tonelada-mes /100/;

Parameter
CostDF(k) Costo por tonelada de producto del destino final (USD-ton)
/CIU    232
 IM     83.6/;

Parameter CostEE Costo de la electricidad ($-KWh) /2.082/;
Parameter Cot cotizacion del dolar /41.25/;

Parameter CostR(c) Costo unitario de reactivo por tonelada (USD-ton)
/NaOH               1067
 MKLN               81
 NaOH12M            146
 Na2SiO3            720
 Na2S               700
/;

Parameter Cost_Volqueta   Costo por volqueta  (USD-ton) /96.97/;
Parameter Cap_vol    Capacidad de la volqueta (ton) /14/;

Parameter Ro(k)    Densidad del producto a la entrada del sistema de disposicion final (Kg-m3) /CIU    1200
 IM     1200/;

Parameter Roc(c) Densidad del compuesto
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
 PbS                     1000/;

Parameter Ef_EE_inv(k) Eficiencia energetica del proceso /eledep1  1.428
eledep2   1.428/;
Parameter Vol_EE(k) Voltaje del proceso /eledep1   3
eledep2   3/;

Parameter PM(c) Peso molecular
/Zn_s               65.38
 Pb_s               207.2  
 Fe_s               55.845
 OtherM_s           207.2  
 NaOH               40
 water              18
 sludge             207.2
 Zn_ac              65.38
 Pb_ac              207.2 
 Fe_ac              55.845
 Na2S               78
 PbS                239.3/;

Parameter PV(c) precio de venta /Zn_s               3300
 Pb_s               2055 /;

Parameter Cant_maxPB cantidad maxima de Pb en el residuo /0.001/;

* Big-M parameters
Parameter M, M1, M_DF, M_tr, M_pro, M_elec;
M1 = F0 * 11;
M_DF = F0 * CostDF('CIU');
M_tr = Cost_Volqueta * F0 / Cap_vol;
M_pro = M1 * CostR('NaOH');
M_elec = F0 * CostEE * 1000 * 96500 * Vol_EE('eledep1');
M = M_DF + M_tr + M_pro + M_elec;

* Parámetros para análisis de sensibilidad
Parameter quiero_analisis_DeltaG "Activar análisis de sensibilidad con DeltaG (1=si, 0=no)" /0/;
Parameter Max_iter_DeltaG "Número máximo de iteraciones para DeltaG" /5/;
Parameter Paso_sens_DeltaG "Incremento por iteración en DeltaG" /0.00257/;

Parameter quiero_analisis_C0 "Activar análisis de sensibilidad con C0 aleatorias (1=si, 0=no)" /0/;
Parameter Max_iter_C0 "Número máximo de iteraciones para C0" /100/;

Parameter quiero_analisis_top5 "Activar análisis de top 5 alternativas (1=si, 0=no)" /1/;
Parameter Max_iter_top5 "Número máximo de iteraciones para top5" /5/;

* Tabla para C0_mean (para análisis C0)
Table C0_mean(c,*) "Valores medios y desviación estándar"
                  mean      std_dev
   Zn_s           0.3472      0.0703  
   Pb_s           0.0241      0.009  
   Fe_s           0.2042      0.0425;
