object paquete{

	var estaPago = false 

	method precio(destino){
		return destino.precioPaquete()
	}

	method estaPago(){
		return estaPago
	}

	method estaPago(pago){         //no sé si hacerlo así está bien
		estaPago = pago
	}

}




object matrix{

	method precioPaquete(){
		return 500
	}

	method puedePasar(persona, paquete){     // acá tengo que corroborar que el paquete este pago?
		return persona.puedeLlamar() && paquete.estaPago()
	}
}



object puenteBrooklyn{

	method precioPaquete(){
		return 150
	}

	method puedePasar(persona, paquete){
		return persona.peso() <= 1000 && paquete.estaPago()
	}
}





object jeanGray{

	const puedeLlamar = true

	method puedeLlamar(){
		return puedeLlamar
	}

	method peso(){
		return 65
	}
}



object neo{

	var tieneCredito = true   

	method peso(){
		return 0
	}

	method puedeLlamar(){
		return tieneCredito
	}

	method cambiarCredito(nuevoCredito){   // está bien modificar el estado de tieneCredito así?
		tieneCredito = nuevoCredito
	}
}





object saraConnor{

	var peso = 0

	var vehiculo = moto

	method vehiculo(nuevoVehiculo){
		vehiculo = nuevoVehiculo
	}

	method puedeLlamar(){
		return false
	}

	method pesoPropio(nuevoPeso){
		peso = nuevoPeso
	}

	method peso(){
		return peso + vehiculo.peso()
	}
	
}



object moto{

	method peso(){
		return 100
	}
}



object camion{

	var cantidadAcoplados = 0

	method peso(){
		return 500 + (500 * cantidadAcoplados)
	}

	method cantidadAcoplados(acoplados){
		cantidadAcoplados = acoplados
	}
}