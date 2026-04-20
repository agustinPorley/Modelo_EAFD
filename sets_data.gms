sets
    c componentes /Zn_s, Pb_s, Fe_s, OtherM_s, MKLN, NaOH, NaOH12M, Na2SiO3, water, sludge, Zn_ac, Pb_ac, Fe_ac, Na2S, PbS/
    p puerto /in, out/
    kk procesos /Est,Disac, sep, eledep1, CIU, IM,Pre, eledep2/
    kFD(kk) final disposal /CIU, IM/
    kpro(kk) procesos posibles /Est, Disac, sep, eledep1,Pre, eledep2/
    kele(kk) procesos electroquimicos /eledep1, eledep2/
    d corrientes extras /1*5/
    cacu(c) componentes en fase acuosa /MKLN, NaOH, NaOH12M, Na2SiO3, water, Zn_ac, Pb_ac, Fe_ac, Na2S/
    c_s(c) Componentes en estado solido /Zn_s, Pb_s, Fe_s, OtherM_s, sludge, PbS/
    alias(k,kk)
    alias(c,cc);
