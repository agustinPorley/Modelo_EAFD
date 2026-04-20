*Funcion objetivo
FO.. CT*F0 =e= Gan - sum(k, CostT(k)*y(k));

*Restricciones logicas
L1..        y('disac') + b('1') + b('2') =e= 1;
L2..        y('eledep2') + y('Pre') + b('3') =e= y('disac');
L3..        y('sep') =e= y('disac');
L4..        1 - y('sep') + b('4') + b('5') =g= 1;
L5..        1 - b('5') + y('EST') =g= 1;
L6..        1 - b('1') + y('EST') =g= 1;
L7..        1 - b('4') - b('2') - y('EST') + y('CIU') + y('IM') =g= 1;
L8..        y('CIU') + y('IM') =e= 1;
L9..        y('disac') =e= y('eledep1');

*Restriccion para controlar el objetivo y hacer analisis
RCT..       CT =l= Epsilon;

MODEL Costo /ALL/;
* Si no tiene solucion MINLP descomente y pruebe otra opcion
* option MINLP=scip;
Solve Costo using MINLP maximizing CT;

* Exportar resultados a GDX para visualizaciones
execute_unload 'results.gdx' F.l, W.l, CostT.l, Cost_Pro.l, Cost_DF.l, Cost_Transp.l, Cost_EE.l, Gan.l, CT.l, ConcPb.l, Conc_Zn.l, y.l, b.l;
