/// @description Analiza a probabilidade de uma carta vencer por número
/// @param card Carta a ser analizada
function analyze_cards(card){
	var discarted_cards = array_concat(global.bot_hand, global.discarts) // inclui discartes e cartas na mão do bot
	
	var bigger_cards = 0
	var smaller_cards = 0
	
	// dificuldade: Impossível
	if (global.game_dificult >= 3)
	{
		for (var i = 0; i < array_length(discarted_cards); i++)
		{
			// se a carta for diferente mas do mesmo elemento
			if (discarted_cards[i] != card && discarted_cards[i].info.element == card.info.element)
			{
				if (discarted_cards[i].info.number > card.info.number)
					bigger_cards += 1
				else if (discarted_cards[i].info.number < card.info.number)
					smaller_cards += 1
			}
		}
	}
	
	var result = (card.info.number - smaller_cards - 1) / (9 - (smaller_cards + bigger_cards))
	
	return result
}