class NaveBaliza {
    var velocidad = 0
    var direccion = 0
    var colorDeBaliza = "Negro"
    var combustible = 0
    var elColorFueCambiado = false
    
    method estaDeRelajo() = self.estaTranquila() and not elColorFueCambiado
    method estaTranquila() = combustible >= 4000 and velocidad <= 12000 and colorDeBaliza != "Rojo"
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
        elColorFueCambiado = true
    }
    method cargarCombustible(cantidad) {
        combustible += cantidad
    }
    method descargarCombustible(cantidad) {
        combustible = (combustible - cantidad).max(0)
    }
    method recibirAmenaza() {
        self.escapar()
        self.avisar()
    }
    method escapar() {
        self.irHaciaElSol()
    }
    method avisar() {
        self.cambiarColorDeBaliza("Rojo")
    }
}

class NavePasajeros {
    var velocidad = 0
    var direccion = 0
    var property pasajeros
    var racionesDeComida = 0
    var racionesDeBebida = 0
    var combustible = 0
    
    method estaDeRelajo() = racionesDeComida >= 50
    method estaTranquila() = combustible >= 4000 and velocidad <= 12000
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
    method recibirAmenaza() {
        self.escapar()
        self.avisar()
    }
    method escapar() {
        self.acelerar(velocidad * 2)
    }
    method avisar() {
        self.descargarComida(pasajeros * 1)
        self.descargarBebida(pasajeros * 2)
    }
}

class NaveCombate {
    var velocidad = 0
    var direccion = 0
    var esVisible = true
    var misilesDesplegados = true
    const mensajes = []
    var combustible = 0
    
    method estaDeRelajo() = self.estaTranquila()
    method estaTranquila() = combustible >= 4000 and velocidad <= 12000 and !misilesDesplegados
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
    method recibirAmenaza() {
        self.escapar()
        self.avisar()
    }
    method escapar() {
        self.acercarseUnPocoAlSol()
        self.acercarseUnPocoAlSol()
    }
    method avisar() {
        self.emitirMensaje("Amenaza Recibida")
    }
}

class NaveHospital inherits NavePasajeros {
    var property losQuirofanosEstanPreparados

    override method estaTranquila() = super() and not losQuirofanosEstanPreparados
    method losQuirofanosEstanPreparados() = losQuirofanosEstanPreparados
    override method recibirAmenaza() {
        super()
        losQuirofanosEstanPreparados = true 
    }
}

class NaveCombateSigilosa inherits NaveCombate {
    override method estaTranquila() = super() and esVisible
    override method recibirAmenaza() {
        super()
        self.desplegarMisiles()
        self.ponerseInvisible()
    }
}