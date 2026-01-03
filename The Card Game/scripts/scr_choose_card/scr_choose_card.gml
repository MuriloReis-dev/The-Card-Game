/// @description Calcula melhor jogada para o bot
function choose_card()
{
	// array para guardar os scores das cartas
	var card_scores = array_create(array_length(global.bot_hand))
	for (var i = 0; i < array_length(global.bot_hand); i++)
		card_scores[i] = {card: global.bot_hand[i], card_score: 0}
	
	// dificuldade: Média
	if (global.game_dificult >= 1)
	{
		var better_elements = analyze_score(global.bot_score)
		
		// == Sistema de pontuação para as cartas baseado em importância e chance de vencer ==
		for (var i = 0; i < array_length(global.bot_hand); i++)
		{
			var card = global.bot_hand[i]
			var card_score = 0
			card_score += analyze_cards(card)
			
			for (var ii = 0; ii < array_length(better_elements); ii++)
			{
				if (card.info.element == better_elements[ii])
					card_score += 1 // valor baseado no elemento
			}
			card_scores[i].card_score += card_score
		}
	}
	
	// dificuldade: Difícil
	if (global.game_dificult >= 2)
	{
		var better_elements = analyze_score(global.player_score)
		
		// == Sistema de pontuação para as cartas baseado em importância e chance de vencer ==
		for (var i = 0; i < array_length(global.bot_hand); i++)
		{
			var card = global.bot_hand[i]
			var card_score = 0
		
			for (var ii = 0; ii < array_length(better_elements); ii++)
			{
				if (global.element_wins[card.info.element] == better_elements[ii])
					card_score += 1 // valor baseado no elemento
				if (card.info.element == better_elements[ii])
					card_score += analyze_cards(card)
			}
			card_scores[i].card_score += card_score
		}
	}
	
	// == Escolhe a(s) carta(s) com maior score ==
	var choosen_cards = []
	for (var i = 0; i < array_length(card_scores); i++)
	{
		if (array_length(choosen_cards) == 0 || card_scores[i].card_score > choosen_cards[0].card_score) // se for maior que a anterior ou primeira
			choosen_cards = [card_scores[i]]
		else if (card_scores[i].card_score == choosen_cards[0].card_score) // se for igual à anterior
			choosen_cards = array_concat(choosen_cards, [card_scores[i]])
		
		show_debug_message($"Carta: {card_scores[i].card.info}; Score: {card_scores[i].card_score}")
	}
	show_debug_message($"=====================================================================")
	
	// == decide a carta jogada ==
	return choosen_cards[irandom(array_length(choosen_cards) - 1)].card
}