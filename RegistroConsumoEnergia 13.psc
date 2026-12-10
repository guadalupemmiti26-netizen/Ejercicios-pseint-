Algoritmo RegistroConsumoEnergia
    Definir i Como Entero
    Definir consumo, consumoTotal, costoBase Como Real
    Definir cargo, total Como Real
    Definir costoUnitario Como Real
	
    costoUnitario <- 2.40
    consumoTotal <- 0
    costoBase <- 0
	
    MostrarInstrucciones
	
    Para i <- 1 Hasta 4 Hacer
        Escribir "Consumo del equipo ", i, " en kWh:"
        Leer consumo
		
        consumoTotal <- consumoTotal + consumo
        costoBase <- costoBase + CalcularCosto(consumo, costoUnitario)
    FinPara
	
    cargo <- CalcularCargo(consumoTotal, costoBase)
    total <- costoBase + cargo
	
    MostrarResumen(consumoTotal, costoBase, cargo, total)
FinAlgoritmo


SubProceso MostrarInstrucciones
    Escribir "Registra el consumo de los 4 equipos."
    Escribir "El costo por kWh es de \)2.40."
    Escribir "Si el consumo supera 50 kWh, se aplica un cargo del 6%."
FinSubProceso


Funcion costo <- CalcularCosto(consumo, costoUnitario)
    Definir costo Como Real
	
    costo <- consumo * costoUnitario
FinFuncion


Funcion cargo <- CalcularCargo(consumoTotal, costoBase)
    Definir cargo Como Real
	
    Si consumoTotal > 50 Entonces
        cargo <- costoBase * 0.06
    SiNo
        cargo <- 0
    FinSi
FinFuncion


SubProceso MostrarResumen(consumoTotal, costoBase, cargo, total)
    Escribir "Consumo total: ", consumoTotal, " kWh"
    Escribir "Costo base: \(", costoBase
    Escribir "Cargo adicional: \)", cargo
    Escribir "Total a pagar: $", total
FinSubProceso
	
