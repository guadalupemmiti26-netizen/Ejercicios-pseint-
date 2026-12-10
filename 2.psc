
	Funcion subtotal <- CalcularSubtotal(precio, cantidad)
		subtotal <- precio * cantidad
FinFuncion

Funcion total <- CalcularConDescuento(subtotal)
    Si subtotal > 500 Entonces
        total <- subtotal * 0.90
    SiNo
        total <- subtotal
    FinSi
FinFuncion

Algoritmo CompraConDescuento
    Definir precio, cantidad, subtotal, total Como Real
	
    Escribir "Precio del producto:"
    Leer precio
    Escribir "Cantidad:"
    Leer cantidad
	
    subtotal <- CalcularSubtotal(precio, cantidad)
    total <- CalcularConDescuento(subtotal)
	
    Escribir "Subtotal: \(", subtotal
    Escribir "Total a pagar: \)", total
FinAlgoritmo	
