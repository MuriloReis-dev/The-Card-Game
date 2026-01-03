/// @description Pega uma carta aleatoriamente do baralho e cria uma instância
function draw_card(draw_x, draw_y){
	var card_index = irandom(global.deck_size - 1) // sorteia um número
	var card = global.deck[card_index] // pega a carta do baralho
	
	array_delete(global.deck, card_index, 1) // deleta a carta do baralho
	global.deck_size -= 1 // diminui o tamanho do baralho
	
	// criação das instâncias
	var inst = instance_create_layer(
	    draw_x,
	    draw_y,
	    "Instances",
	    obj_card,
		{info: card}
	);
	
	return inst;
}