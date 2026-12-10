SubProceso MostrarBienvenida
Escribir "Bienvenido al cine lui"
FinSubProceso

Funcion total <- CalcularTotal(precio, cantidad)
    total <- precio * cantidad
FinFuncion

Algoritmo VentaBoletos
    Definir precio, cantidad, total Como Real
	
    MostrarBienvenida
	
    Escribir "Precio de cada boleto:"
    Leer precio
    Escribir "Cantidad de boletos:"
    Leer cantidad
	
    total <- CalcularTotal(precio, cantidad)
	
    Escribir "Boletos comprados: ", cantidad
    Escribir "Total a pagar: \)", total
FinAlgoritmo
