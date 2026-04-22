Estructura de archivos del modelo GAMS (sistema de valorizacion de residuo de aceria)

Archivos creados:
- main.gms        -> Orquestador que incluye los módulos
- sets_data.gms   -> Declaracion de conjuntos y alias
- params.gms      -> Parametros y calculo de Big-M
- tables.gms      -> Tablas grandes (Ef, SigmaR, DeltaG, GammaG)
- vars_eqs.gms    -> Variables y lista de ecuaciones
- ops_eqs.gms     -> Definicion de ecuaciones (balances y operaciones)
- logic_obj.gms   -> Objetivo, restricciones lógicas y solve
- display.gms     -> Sentencias display
- original_full_model.gms -> Respaldo con el modelo original

Ejecucion:
- Ejecutar en PowerShell: gams main.gms

Notas:
- He corregido la ortografía de la instrucción SOLVE (maximizing).
- Si VS Code muestra error del terminal por ruta a "gams", revise que GAMS esté instalado y en PATH.
- Se incluyó un ajuste de terminal recomendado en ".vscode/settings.json" si desea que VS Code use PowerShell.
