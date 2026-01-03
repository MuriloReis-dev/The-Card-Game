/* VARIÀVEIS DE INSTÂNCIA
	== Boolean ==
	info: objeto com informação sobre elemento e número da carta
	is_player: define se a carta pertence ao player
	is_score: define se a carta representa um score no placar
	played: define se a carta foi jogada
	discarted: define se a carta foi descartada
	on_position: define se a carta chegou na target position
	
	== Real ==
	spd: velocidade de movimento durante animação
	hspd: velocidade horizontal
	vspd: velocidade vertical
*/

if (is_undefined(info))
	info = {element: CARD_ELEMENT.FIRE, number: 1}

initial_depth = 0

initial_x = x
initial_y = y

// ANIMAÇÂO DRAW
// velocidade para a animação de draw
target_x = x
target_y = y
