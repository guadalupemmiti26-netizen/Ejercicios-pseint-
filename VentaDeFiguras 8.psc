SubProceso MostrarBienvenida
    Escribir "Bienvenido a moon figuras coleccionables"
FinSubProceso

SubProceso MostrarOpciones
    Escribir "Elige una figura:"
    Escribir "1. Dragón azul: $350"
    Escribir "2. Ponyo : $280"
    Escribir "3. Gato mágico: $420"
FinSubProceso

Funcion precio <- ObtenerPrecio(opcion)
    Segun opcion Hacer
        1:
            precio <- 350
        2:
            precio <- 280
        3:
            precio <- 420
        De Otro Modo:
            precio <- 0
    FinSegun
FinFuncion

Funcion subtotal <- CalcularSubtotal(precio, cantidad)
    subtotal <- precio * cantidad
FinFuncion

SubProceso MostrarDespedida
    Escribir "Gracias por visitar la tienda"
FinSubProceso

Algoritmo VentaDeFiguras
    Definir opcion, cantidad Como Entero
    Definir precio, subtotal Como Real
	
    MostrarBienvenida
    MostrarOpciones
	
    Escribir "Escribe el número de la figura que quieres:"
    Leer opcion
	
    Si opcion >= 1 Y opcion <= 3 Entonces
        Escribir "¿Cuántas figuras quieres comprar?"
        Leer cantidad
		
        precio <- ObtenerPrecio(opcion)
        subtotal <- CalcularSubtotal(precio, cantidad)
		
        Escribir "Precio por figura: \(", precio
        Escribir "Cantidad: ", cantidad
        Escribir "Subtotal a pagar: \)", subtotal
    SiNo
        Escribir "Opción no válida"
    FinSi
	
    MostrarDespedida
FinAlgoritmo
