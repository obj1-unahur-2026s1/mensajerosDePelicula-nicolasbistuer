import destinos.*
import mensajeros.*


object paquete {
  var destino = brooklyn
  var estaPago = false

  method precioTotal() {
      return 50
  }
  method estaPago() {
      return estaPago
  }
  method registrarPago() {
      estaPago = true
  }
  method rechazarPago() {
      estaPago = false
  }
  method cambiarDestino(nuevoDestino) {
      destino = nuevoDestino
  }
  method puedeSerEntregado(unMensajero) {
      return estaPago && destino.dejaEntrar(unMensajero)
  }

  
}

object paquetito {
  
  method estaPago() {
      return true
  }
  method puedeSerEntregado(unMensajero) {
      return true
  }
}

object paquetonViajero{
  const destinos = #{} //el #{} es para crear un conjunto vacío, porque no tendría sentido que un paquete tenga destinos por defecto, ya que el destino es algo que se le asigna al paquete, no algo que el paquete tiene por sí mismo.
  var importePago = 0
  
  method estaPago() {
      return importePago == self.precioTotal()
  }
  method pagoParcial(unImporte) {
      importePago = (importePago + unImporte).min(self.precioTotal()) //el .min(self.precioTotal()) es para que el importePago no sea mayor al precio total, porque no tendría sentido pagar de más
                                                                      //importePago = importePago + unImporte
  }
  method precioTotal() {
      return destinos.size() * 100
  }
  method puedeSerEntregado(unMensajero) {
      return self.estaPago() && destinos.all({d => d.dejaEntrar(unMensajero)}) //el .all() es para verificar que todos los destinos del paquete dejen entrar al mensajero, porque si el paquete tiene varios destinos, el mensajero tiene que poder entrar a todos ellos para poder entregar el paquete
  }

}