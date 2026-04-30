object empresa{
    const mensajeros = #{}
    
    method mensajeros() {
        return mensajeros
    }
    method contratar(unMensajero) {
        mensajeros.add(unMensajero)
    }
    method despedir(unMensajero) {
        mensajeros.remove(unMensajero)
    }
    method despedirTodos() {
        mensajeros.clear()
    }
    method mensajeriaEsGrande() {
        return mensajeros.size() > 2
    }
    
}