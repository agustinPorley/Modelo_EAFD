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

* Exportar resultados a Excel
execute 'gdx2xls results.gdx results.xlsx';

* Set para iteraciones
set i_C0 /1*10000/;
set i_top5 /1*5/;

* Parámetros para análisis C0 y top5
parameter report_C0(*,*);
parameter Sel_C0(*,*);
parameter report_top5(*,*);
parameter report1_top5(*,*,*);

parameter Epsilon_backup;
* Análisis de sensibilidad con C0 aleatorias (si activado)
if (quiero_analisis_C0 = 1,
    Epsilon_backup = Epsilon;
    Epsilon = 1000;
    loop(i_C0$(ord(i_C0) <= Max_iter_C0),
        C0(c) = normal(C0_mean(c,'mean'), C0_mean(c,'std_dev'));
        C0('Pb_s') $ (C0('Pb_s') < 0) = 0;
        C0('OtherM_s') = 1 - C0('Zn_s') - C0('Pb_s') - C0('Fe_s');
        Solve Costo using MINLP maximizing CT;
        report_C0(i_C0,'Conc Zn') = C0('Zn_s');
        report_C0(i_C0,'Conc Pb') = C0('Pb_s');
        report_C0(i_C0,'Conc Fe') = C0('Fe_s');
        report_C0(i_C0,'Conc Otros') = C0('OtherM_s');
        report_C0(i_C0,'Func. Obj') = CT.l;
        Sel_C0(i_C0,k) = y.l(k);
    );
    Epsilon = Epsilon_backup;
    display report_C0;
    execute_unload 'c0_results.gdx' report_C0, Sel_C0;
    execute 'gdx2xls c0_results.gdx c0_results.xlsx';
);

* Análisis de top 5 alternativas (si activado)
if (quiero_analisis_top5 = 1,
    loop(i_top5,
        Solve Costo using MINLP maximizing CT;
        report1_top5(i_top5,kpro,'Costo por proceso') = Cost_Pro.l(kpro);
        report1_top5(i_top5,kFD,'Costo DF') = Cost_DF.l(kFD);
        report1_top5(i_top5,kFD,'Costo Trans') = Cost_Transp.l(kFD);
        report1_top5(i_top5,kele,'Costo EE') = Cost_EE.l(kele);
        report_top5(i_top5,'Ganancia') = Gan.l;
        report_top5(i_top5,'Costo por tonelada a tratar') = CT.l;
        report_top5(i_top5,'Gan') = Gan.l;
        report1_top5(i_top5,k,'Eleccion') = y.l(k);
        report_top5(i_top5,'Restrrccion') = Epsilon;
        Epsilon = report_top5(i_top5,'Costo por tonelada a tratar') - 0.5 * ord(i_top5);
    );
    display report_top5, report1_top5;
    execute_unload 'top5_results.gdx' report_top5, report1_top5;
    execute 'gdx2xls top5_results.gdx top5_results.xlsx';
);
parameter Epsilon_backup;
