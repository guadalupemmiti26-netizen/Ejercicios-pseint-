SubProceso MostrarBienvenida
    Escribir "Bienvenido a la librería"
FinSubProceso

SubProceso MostrarOpciones
    Escribir "Elige un libro:"
    Escribir "1. El principito: $180"
    Escribir "2. Cien años de soledad: $320"
    Escribir "3. Don Quijote de la Mancha: $250"
FinSubProceso

Funcion precio <- ObtenerPrecio(opcion)
    Segun opcion Hacer
        1:
            precio <- 180
        2:
            precio <- 320
        3:
            precio <- 250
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

Algoritmo VentaDeLibros
    Definir opcion, cantidad Como Entero
    Definir precio, subtotal Como Real
	
    MostrarBienvenida
    MostrarOpciones
	
    Escribir "Escribe el número del libro que quieres:"
    Leer opcion
	
    Si opcion >= 1 Y opcion <= 3 Entonces
        Escribir "¿Cuántos libros quieres comprar?"
        Leer cantidad
		
        precio <- ObtenerPrecio(opcion)
        subtotal <- CalcularSubtotal(precio, cantidad)
		
        Escribir "Precio por libro: \(", precio
        Escribir "Cantidad: ", cantidad
        Escribir "Subtotal a pagar: \)", subtotal
    SiNo
        Escribir "Opción no válida"
    FinSi
	
    MostrarDespedida
FinAlgoritmo
