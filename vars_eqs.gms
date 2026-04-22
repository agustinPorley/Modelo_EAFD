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
Conc_Zn;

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
RCT;
