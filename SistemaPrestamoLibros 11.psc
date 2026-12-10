Algoritmo SistemaPrestamoLibros
    Definir cantidadLibros, dias, i, librosTarde Como Entero
    Definir multa, multaTotal, descuento, total Como Real
	
    MostrarReglas
	
    Escribir "¿Cuántos libros se devolvieron?"
    Leer cantidadLibros
	
    multaTotal <- 0
    librosTarde <- 0
	
    Para i <- 1 Hasta cantidadLibros Hacer
        Escribir "Días transcurridos para el libro ", i, ":"
        Leer dias
		
        multa <- CalcularMulta(dias)
        multaTotal <- multaTotal + multa
		
        Si dias > 7 Entonces
            librosTarde <- librosTarde + 1
        FinSi
    FinPara
	
    Si librosTarde >= 3 Entonces
        descuento <- multaTotal * 0.10
    SiNo
        descuento <- 0
    FinSi
	
    total <- multaTotal - descuento
	
    MostrarResumen(cantidadLibros, multaTotal, descuento, total)
FinAlgoritmo


SubProceso MostrarReglas
    Escribir "Cada libro tiene 7 días sin costo."
    Escribir "Por cada día adicional se cobran $5."
    Escribir "Si se devuelven tarde 3 o más libros, se descuenta 10%."
FinSubProceso


Funcion multa <- CalcularMulta(dias)
    Definir multa Como Real
	
    Si dias > 7 Entonces
        multa <- (dias - 7) * 5
    SiNo
        multa <- 0
    FinSi
FinFuncion


SubProceso MostrarResumen(cantidadLibros, multaTotal, descuento, total)
    Escribir "Libros procesados: ", cantidadLibros
    Escribir "Multa total: \(", multaTotal
    Escribir "Descuento: \)", descuento
    Escribir "Total a pagar: \(", total
FinSubProceso

