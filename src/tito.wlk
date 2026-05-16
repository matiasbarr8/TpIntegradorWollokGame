import wollok.game.*
import juego.*
import objetos.*

const velocidad = 110

object tito {
	var vivo = false
	var position = game.at(2,0)
	var vidas = 0
	method image() = "tito.gif"
	method position() = position

	//Vidas
	method perderVida() {
		if(self.juegoTerminado()){
			juegoWollokRun.terminarJuego()
		}
		vidas = 0.max(vidas - 1)
		position = game.at(2,0)
	}
	
	method juegoTerminado(){
		return vidas == 0
	}

	method vidas() = vidas
	
	//Movimiento de Tito
	method saltar(){
		self.subirUnaPosicion()
		game.schedule(velocidad*3,{self.bajarUnaPosicion()})
	}
	method moverseHaciaArriba() {
		self.subirUnaPosicion()
	}
	
	method subirUnaPosicion(){
		position = position.up(1)
	}

	method moverseHaciaAbajo() {
		self.bajarUnaPosicion()
	}

	method bajarUnaPosicion(){
		position = position.down(1)
	}
	method morir(){
		vivo = false
	}
	method iniciar() {
		vivo = true
	}
	method estaVivo() {
		return vivo
	}
}

