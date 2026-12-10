SubProceso MostrarBienvenida
    Escribir "Bienvenido a la galería de cuadros van gogh"
FinSubProceso

Funcion subtotal <- CalcularSubtotal(precio, cantidad)
    subtotal <- precio * cantidad
FinFuncion

SubProceso MostrarDespedida
    Escribir "Gracias por tu compra"
FinSubProceso

Algoritmo VentaDeCuadros
    Definir precio, cantidad, subtotal Como Real
	
    MostrarBienvenida
	
    Escribir "Ingresa el precio de cada cuadro:"
    Leer precio
	
    Escribir "Ingresa la cantidad de cuadros:"
    Leer cantidad
	
    subtotal <- CalcularSubtotal(precio, cantidad)
	
    Escribir "Cuadros vendidos: ", cantidad
    Escribir "Subtotal a pagar: \(", subtotal
	
    MostrarDespedida
FinAlgoritmo
