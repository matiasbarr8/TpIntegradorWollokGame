import wollok.game.*

class Texto {
	
	var property texto
	const color
	const x 
	const y 
	
	method initialize(){
		if(not colores.contiene(color)){
			self.error("Color invalido, debe ser azul, rojo o verde")
		}
	}
	method position() = game.at(x,y)
	method text() = texto
	method textColor() = color
}

object colores {
  const property colores = [rojo,verde,azul] 
  method contiene(unColor){
	return colores.contains(unColor)
  }
}

object rojo {
  method color(){
	return "FF0000FF"
  }
}
object azul {
  method color() {
	return  "0000FFFF"
  }
}

object verde {
	method color(){
		return "00FF00FF"
	}
}
