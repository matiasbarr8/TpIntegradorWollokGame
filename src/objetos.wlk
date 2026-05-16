import wollok.game.*
import juego.*
import tito.*


class Obstaculo{
	var position = null
	const x
	const y
	method position() = position
	method posicionar() {
		position = game.at(game.width() + x,suelo.position().y() + y)
	}

	method iniciar(){
		self.posicionar()
		game.onTick(velocidad,"moverObstaculo",{self.mover()})
	}
	method mover(){
		position = position.left(1)
		if (position.x() == -1){
			self.posicionar()
		}
	}
	method chocar(){
        tito.perderVida()
	}
	method detener(){
		game.removeTickEvent("moverObstaculo")
	}
}
class Pala inherits Obstaculo{
	method image() = "pala.png"
}
class Demonio inherits Obstaculo{
	method image() = "demonio.png"
}
class Avion inherits Obstaculo{

	method image() = "avion.png"

	override method mover(){
		position = position.right(1)
		if (position.x() == -1){
			self.posicionar()
		}
	}
}