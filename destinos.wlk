import mensajeros.*


object brooklyn {
  
  method dejaEntrar(unMensajero) {
      return unMensajero.pesoTotal() <= 1000
  }
}

object laMatrix {

  method dejaEntrar(unMensajero) {
      return unMensajero.puedeHacerLlamada()
  }

}