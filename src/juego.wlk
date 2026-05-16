
import wollok.game.*
import tito.* 
import objetos.*
import texto.*

object juegoWollokRun{
    const pala1 = new Pala(x=-5,y=0)
	const demonio = new Demonio(x=-2,y=1)
	const avion = new Avion(x=-20,y=8)
	const musica = game.sound("musica.mp3")
	var contadorDeKilometros = 0

	method configurar(){
		game.addVisual(tituloJuego)
		game.addVisual(espacioJugar)
		keyboard.space().onPressDo{ self.jugar()}
		game.onCollideDo(tito,{ objeto => objeto.chocar()})
	}
	method configurarNivel1(){
		game.addVisual(tito)
        game.addVisual(pala1)
		game.addVisual(vida)
        pala1.posicionar()
		avion.posicionar()
		game.schedule(6000,{self.moverAvion()})
		game.onTick(1000,"sumar1Km",{self.sumar1Km()})
        game.onCollideDo(tito,{ objeto => objeto.chocar()})
	}

	method configurarNivel2(){
		self.configurarSonido()
		game.addVisual(nivel2)
		game.schedule(3000,{game.removeVisual(nivel2)})
		game.addVisual(demonio)
		avion.iniciar()
        demonio.posicionar()
		demonio.iniciar()
		game.addVisual(tito)
		tito.iniciar()
        keyboard.space().onPressDo{ tito.saltar()}
		game.schedule(6000,{self.moverAvion()})
		game.schedule(16000,{self.moverAvion()})
		game.onTick(1000,"sumar1Km",{self.sumar1Km()})
        game.onCollideDo(tito,{ objeto => objeto.chocar()})	
	}
    
    method jugar(){
		if (tito.estaVivo()) {
            tito.saltar()
			tito.moverseHaciaArriba()
			tito.moverseHaciaAbajo()
		}
        else {
			game.removeVisual(gameOver)
			self.iniciarJuego()
		}
	}

	method iniciarJuego(){
		self.configurarNivel1()
        game.removeVisual(tituloJuego)
		game.removeVisual(espacioJugar)
		tito.iniciar()
		pala1.iniciar()
		avion.iniciar()
		game.schedule(15000, {self.configurarNivel2()})
	}

	method terminarJuego(){

        if (tito.juegoTerminado()){
		    game.clear()
		    game.addVisual(gameOver)
            game.addVisual(rParaReiniciar)
			self.marcadorKilometros()
		}
		keyboard.r().onPressDo{
            game.clear()
			contadorDeKilometros = 0
            self.configurar()
            self.iniciarJuego()
        }
	}

	method configurarSonido(){
		musica.shouldLoop(true)
		game.schedule(500, {musica.play()})
		musica.volume(1)
	}

	method contadorDeKilometros() = contadorDeKilometros

	method sumar1Km(){
		contadorDeKilometros = contadorDeKilometros + 1
	}

	method marcadorKilometros() {
		const numKmRecorridos = new Texto(texto = self.contadorDeKilometros().toString(), color = rojo,x=10,y=2)
		game.addVisual(kmRecorridos)
		game.addVisual(numKmRecorridos)
	}
	
	method moverAvion() {
		game.addVisual(avion)
		avion.iniciar()
		avion.posicionar()
	}
}

object vida {
  method image() = "vida.png"
   method position() = game.at(18,8)
}
object tituloJuego {
	method image() = "wollokRun.png"
    method position() = game.at(6,5)
}
object gameOver {
	method position() = game.at(6,5)
	method image() = "gameover.png"
}
object rParaReiniciar {
  	method position() = game.at(6,2)
	method image() = "reinicio.png"
}
object espacioJugar {
	method position() = game.at(6,2)
	method image() = "spaceJugar.png"
}
object nivel2 {
  	method position() = game.at(6,5)
	method image() = "nivel2.png"
}
object kmRecorridos {
  	method position() = game.at(7,2)
	method image() = "kilometros.png"
}

object suelo{
	method position() = game.origin()
	method image() = "suelo.png"
}
