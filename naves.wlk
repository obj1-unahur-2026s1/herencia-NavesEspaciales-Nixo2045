class NaveBaliza {
    var velocidad = 0
    var direccion = 0
    var colorDeBaliza = "Negro"
    var combustible = 0
    
    method prepararViaje() {
        self.cambiarColorDeBaliza("Verde")
        self.ponerseParaleloAlSol()
        self.cargarCombustible(30000)
        self.acelerar(5000)
    }
    method acelerar(cuanto) {
        velocidad = ( (velocidad + cuanto).min(100000) ).max(0)
    }
    method desacelerar(cuanto) {
        velocidad = ( (velocidad - cuanto).min(100000) ).max(0)
    }
    method irHaciaElSol() {
        direccion = 10
    }
    method escaparDelSol() {
        direccion = -10
    }
    method ponerseParaleloAlSol() {
        direccion = 0
    }
    method acercarseUnPocoAlSol() {
        self.irHaciaElSol()
    }
    method alejarseUnPocoDelSol() {
        self.escaparDelSol()
    }
    method cambiarColorDeBaliza(colorNuevo) {
        colorDeBaliza = colorNuevo
    }
    method cargarCombustible(cantidad) {
        combustible += cantidad
    }
    method descargarCombustible(cantidad) {
        combustible = (combustible - cantidad).max(0)
    }
}

class NavePasajeros {
    var velocidad = 0
    var direccion = 0
    var property pasajeros
    var racionesDeComida = 0
    var racionesDeBebida = 0
    var combustible = 0
    
    method prepararViaje() {
        self.cargarComida(4 * pasajeros)
        self.cargarBebida(6 * pasajeros)
        self.acercarseUnPocoAlSol()
        self.cargarCombustible(30000)
        self.acelerar(5000)
    }
    method acelerar(cuanto) {
        velocidad = ( (velocidad + cuanto).min(100000) ).max(0)
    }
    method desacelerar(cuanto) {
        velocidad = ( (velocidad - cuanto).min(100000) ).max(0)
    }
    method irHaciaElSol() {
        direccion = 10
    }
    method escaparDelSol() {
        direccion = -10
    }
    method ponerseParaleloAlSol() {
        direccion = 0
    }
    method acercarseUnPocoAlSol() {
        self.irHaciaElSol()
    }
    method alejarseUnPocoDelSol() {
        self.escaparDelSol()
    }
    method cargarComida(cantidad) {
        racionesDeComida += cantidad
    }
    method descargarComida(cantidad) {
        racionesDeComida -= cantidad
    }
    method cargarBebida(cantidad) {
        racionesDeBebida += cantidad
    }
    method descargarBebida(cantidad) {
        racionesDeBebida -= cantidad
    }
    method cargarCombustible(cantidad) {
        combustible += cantidad
    }
    method descargarCombustible(cantidad) {
        combustible = (combustible - cantidad).max(0)
    }
}

class NaveCombate {
    var velocidad = 0
    var direccion = 0
    var esVisible = true
    var misilesDesplegados = true
    const mensajes = []
    var combustible = 0
    
    method prepararViaje() {
        self.ponerseVisible()
        self.replegarMisiles()
        self.acelerar(15000)
        self.emitirMensaje("Saliendo en misión")
        self.cargarCombustible(30000)
        self.acelerar(5000)
        self.acelerar(15000)
    }
    method acelerar(cuanto) {
        velocidad = ( (velocidad + cuanto).min(100000) ).max(0)
    }
    method desacelerar(cuanto) {
        velocidad = ( (velocidad - cuanto).min(100000) ).max(0)
    }
    method irHaciaElSol() {
        direccion = 10
    }
    method escaparDelSol() {
        direccion = -10
    }
    method ponerseParaleloAlSol() {
        direccion = 0
    }
    method acercarseUnPocoAlSol() {
        self.irHaciaElSol()
    }
    method alejarseUnPocoDelSol() {
        self.escaparDelSol()
    }    
    method ponerseVisible() {
        esVisible = true
    }
    method ponerseInvisible() {
        esVisible = false
    }
    method desplegarMisiles() {
        misilesDesplegados = true
    }
    method replegarMisiles() {
        misilesDesplegados = false
    }
    method misilesDesplegados() = misilesDesplegados
    method emitirMensaje(mensaje) { mensajes.add(mensaje) }
    method mensajesEmitidos() = mensajes
    method primerMensajeEmitido() = mensajes.first()
    method ultimoMensajeEmitido() = mensajes.last()
    method esEscueta() = mensajes.all({ p => p.size() <= 30 })
    method emitioMensaje(mensaje) = mensajes.contains(mensaje)
    method cargarCombustible(cantidad) {
        combustible += cantidad
    }
    method descargarCombustible(cantidad) {
        combustible = (combustible - cantidad).max(0)
    }
}