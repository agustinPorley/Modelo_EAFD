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
;

Table DeltaG(c,cc,kk)   Conversion en base del componenente cc de la etapa k
                  Disac      eledep1    Est     Pre     eledep2
Zn_ac.Zn_s        0.5928        0         0       0         0        
Pb_ac.Pb_s        0.3963        0         0       0         0        
Zn_s.Zn_s         0.5928        0         1       0         0        
Pb_s.Pb_s         0.3963        0         0       0         0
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
