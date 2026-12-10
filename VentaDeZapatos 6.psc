SubProceso MostrarBienvenida
		Escribir "Bienvenido a la zapatería"
FinSubProceso

SubProceso MostrarOpciones
    Escribir "Elige un modelo de zapatos:"
    Escribir "1. Tenis: $800"
    Escribir "2. Zapatos formales: $1200"
    Escribir "3. Sandalias: $500"
FinSubProceso

Funcion precio <- ObtenerPrecio(opcion)
    Segun opcion Hacer
        1:
            precio <- 800
        2:
            precio <- 1200
        3:
            precio <- 500
        De Otro Modo:
            precio <- 0
    FinSegun
FinFuncion

Funcion subtotal <- CalcularSubtotal(precio, cantidad)
    subtotal <- precio * cantidad
FinFuncion

SubProceso MostrarDespedida
    Escribir "Gracias por tu compra"
FinSubProceso

Algoritmo VentaDeZapatos
    Definir opcion, cantidad Como Entero
    Definir precio, subtotal Como Real
	
    MostrarBienvenida
    MostrarOpciones
	
    Escribir "Escribe el número del modelo que quieres:"
    Leer opcion
	
    Si opcion >= 1 Y opcion <= 3 Entonces
        Escribir "¿Cuántos pares quieres comprar?"
        Leer cantidad
		
        precio <- ObtenerPrecio(opcion)
        subtotal <- CalcularSubtotal(precio, cantidad)
		
        Escribir "Precio por par: \(", precio
        Escribir "Cantidad de pares: ", cantidad
        Escribir "Subtotal a pagar: \)", subtotal
    SiNo
        Escribir "Opción no válida"
    FinSi
	
    MostrarDespedida
FinAlgoritmo
