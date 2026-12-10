SubProceso MostrarBienvenida
    Escribir "Bienvenido a la tienda de termos"
FinSubProceso

SubProceso MostrarOpciones
    Escribir "1. Termo pequeño: $200"
    Escribir "2. Termo mediano: $300"
    Escribir "3. Termo grande: $420"
FinSubProceso

Funcion precio <- ObtenerPrecio(opcion)
    Segun opcion Hacer
        1: precio <- 200
        2: precio <- 300
        3: precio <- 420
        De Otro Modo: precio <- 0
    FinSegun
FinFuncion

Funcion subtotal <- CalcularSubtotal(precio, cantidad)
    subtotal <- precio * cantidad
FinFuncion

SubProceso MostrarDespedida
    Escribir "Gracias por tu compra"
FinSubProceso

Algoritmo VentaDeTermos
    Definir opcion, cantidad Como Entero
    Definir precio, subtotal Como Real
	
    MostrarBienvenida
    MostrarOpciones
    Escribir "Elige el tamaño del termo:"
    Leer opcion
	
    Si opcion >= 1 Y opcion <= 3 Entonces
        Escribir "¿Cuántos termos quieres?"
        Leer cantidad
        precio <- ObtenerPrecio(opcion)
        subtotal <- CalcularSubtotal(precio, cantidad)
        Escribir "Precio por termo: $", precio
        Escribir "Cantidad: ", cantidad
        Escribir "Subtotal: $", subtotal
    SiNo
        Escribir "Opción no válida"
    FinSi
	
    MostrarDespedida
FinAlgoritmo
