class ArmasFilo{
 var arma
 const longitud
 const filo
 method cambiarArma(otraArma){ arma = otraArma}
 method valorAtaque(){return filo*longitud}
 }

object espada{}
object daga{}
object hacha{}


class ArmaContundente{
const peso
var arma
method valorAtaque(){return peso}
method cambiarAa(otraArma){ arma = otraArma}
}
object maza{}
object martillo{}

class Gladiador{
var vida = 100
method atacar(gladiador){ gladiador.perderVida(gladiador.valorAtaque()) - gladiador.defensa()}
method perderVIda(valor){vida = vida - valor}
method contraatacar(gladiador){
 gladiador.perderVida(gladiador.atacar()) and gladiador.atacar() }
method pelear(gladiador){
self.atacar(gladiador)
gladiador.atacar(self)}
method formarGrupo(gladiador)
method curar(){vida=100}
}
class Mirmillon inherits Gladiador{
var armadura = casco
var fuerza 
var puntosArmadura = 0
var arma
method fuerza(){return fuerza}
method modificarFuerza(otra){fuerza = otra}
method destreza(){ return 15}
method cambiarArmadura(otra) {armadura = otra}
method cambiarAa(otra) {arma = otra}
method recibirpuntosArmadura(puntos){puntosArmadura= puntosArmadura + puntos}
method poderAtaque(unArma) {return unArma.valorAtaque() + self.fuerza()}
method defensa (){ armadura.darPuntosArmadura(self) + self.destreza()}
override method formarGrupo(gladiador){
const nuevoGrupo = new Grupos(nombre="mirmillolandia")
nuevoGrupo.agregar(self)
nuevoGrupo.agregar(gladiador)
return nuevoGrupo}
}
object casco{
 method darPuntosArmadura(gladiador){gladiador.recibirpuntosArmadura(10)}} // return 10
object escudo{
method darPuntosArmadura(gladiador){return 5 + gladiador.destreza()*0.1} }

class Damachaer inherits Gladiador{
 const armas = []
 var destreza 
method fuerza(){return 15}
method poderAtaque (){return self.fuerza() + armas.poderes()}
override method atacar(gladiador){
 destreza = destreza + 1}
method  defensa(){ return destreza /2}

override method formarGrupo(gladiador){
const nuevoGrupo = new Grupos(nombre="D" + self.poderAtaque() + gladiador.poderAtaque()).onString()
nuevoGrupo.agregar(self)
nuevoGrupo.agregsr(gladiador)
return nuevoGrupo}
}
class Grupos{
const nombre
const participantes ={}
var cantPeleas = 0
method agregarParticipante(gladiador){return participantes.add(gladiador)}
method quitarParticipante(gladiador){return participantes.remove(gladiador)}
method puedenCombatir(){participantes.filter({v=>v.vida()>0})}
method campeon(){return participantes.puedeCombatir().max()({g=>g.poderAtaque()})}
method combatirCon(otroGladiador){
self.campeon().pelearCon(otroGladiador.campeon())
self.campeon().pelearCon(otroGladiador.campeon())
self.campeon().pelearCon(otroGladiador.campeon())}
}
object coliseo{
method combatir(grupo1,grupo2){grupo1.combatircon(grupo2)}
method combatircampeon(grupo1){ grupo1.participantes().forEach(grupo1.pelearConCampeon())}
method curarGrupo(grupo){grupo.miembros().forEach({g=>g.curar()})}
method curar(gladiador){return gladiador.curar()}
}
