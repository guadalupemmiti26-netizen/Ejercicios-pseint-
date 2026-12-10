SubProceso MostrarBienvenida
		Escribir "Bienvenido a la agencia de viajes flui"
FinSubProceso

SubProceso MostrarOpciones
    Escribir "Elige un viaje:"
    Escribir "1. Playa: $1500 por persona"
    Escribir "2. Montaña: $1200 por persona"
    Escribir "3. Ciudad: $1800 por persona"
FinSubProceso

Funcion precio <- ObtenerPrecio(opcion)
    Segun opcion Hacer
        1:
            precio <- 1500
        2:
            precio <- 1200
        3:
            precio <- 1800
        De Otro Modo:
            precio <- 0
    FinSegun
FinFuncion

Funcion subtotal <- CalcularSubtotal(precio, cantidad)
    subtotal <- precio * cantidad
FinFuncion

SubProceso MostrarDespedida
    Escribir "Gracias por elegir este viaje :)"
FinSubProceso

Algoritmo VentaDeViajes
    Definir opcion, cantidad Como Entero
    Definir precio, subtotal Como Real
	
    MostrarBienvenida
    MostrarOpciones
	
    Escribir "Escribe el número del viaje que quieres:"
    Leer opcion
	
    Si opcion >= 1 Y opcion <= 3 Entonces
        Escribir "¿Cuántas personas viajarán?"
        Leer cantidad
		
        precio <- ObtenerPrecio(opcion)
        subtotal <- CalcularSubtotal(precio, cantidad)
		
        Escribir "Precio por persona: \(", precio
        Escribir "Cantidad de personas: ", cantidad
        Escribir "Subtotal del viaje: \)", subtotal
    SiNo
        Escribir "Opción de viaje no válida"
    FinSi
	
    MostrarDespedida
FinAlgoritmo
