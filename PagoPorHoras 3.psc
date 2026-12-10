Funcion sueldo <- CalcularSueldo(horas, pagoHora)
 sueldo <- horas * pagoHora
FinFuncion

SubProceso MostrarDespedida
    Escribir "Cálculo terminado"
FinSubProceso

Algoritmo PagoPorHoras
    Definir horas, pagoHora, sueldo Como Real
	
    Escribir "Horas trabajadas:"
    Leer horas
    Escribir "Pago por hora:"
    Leer pagoHora
	
    sueldo <- CalcularSueldo(horas, pagoHora)
	
    Escribir "Sueldo total: \(", sueldo
    MostrarDespedida
FinAlgoritmo
