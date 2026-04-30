import vehiculos.*
import destinos.*

object roberto{
    var property peso = 90 //asumo que el peso puede cambiar. 
    var vehiculo = bicicleta

    method pesoTotal() {
        return peso + vehiculo.peso()
    }
    method cambiarVehiculo(nuevoVehiculo) {
        vehiculo = nuevoVehiculo
    }
    method puedeHacerLlamada() {
        return true
    }
    //method peso() {return peso} //getter
    //method peso(unValor){ peso = unValor} //setter

}

object chuckNorris {
  
    method pesoTotal() {
        return 80
    }
    method puedeHacerLlamada() {
        return true
    }

}

object neo {
    var tieneCredito = false
    //var credito = 0
    
    method pesoTotal() {
        return 0
    }
    method puedeHacerLlamada() {
        return tieneCredito
    }
    //method puedeHacerLlamada() {
    //    return credito > 0
    method cargarCredito() {
        tieneCredito = true
    }
    //method cargarCredito(unValor) {
    //    credito = unValor
    method consumirCredito() {
        tieneCredito = false
    }
    //method consumirCredito(unValor) {
    //    credito = (credito - unValor).max(0) //el .max(0) es para que el credito no sea negativo
}