/// @description Analiza o score do bot
/// @param score_table Tabela de score a ser analizada
function analyze_score(score_table){
	// == verifica o próprio placar ==
	var element_distance = [3, 3, 3] // calcula a distância de vencer com cada elemento
	for (var i = 0; i < CARD_ELEMENT.COUNT; i++) // verifica cada elemento
	{
		// verifica se tem pelo menos um score no elemento da carta
		if (score_table[i] > 0)
		{
			for (var el = 0; el < CARD_ELEMENT.COUNT; el++)
			{
				// diminui distância dos outros elementos sem nenhum score
				if (el != i && score_table[el] == 0)
					element_distance[el]--
			}
		}
		// diminui distância do elemento baseado no score com ele
		element_distance[i] -= score_table[i]
	}
		
	// == verifica elementos com menor distância ==
	var better_elements = []
	for (var i = 0; i < CARD_ELEMENT.COUNT; i++)
	{
		if (array_length(better_elements) == 0) // se não escolheu nenhum
			better_elements = array_concat(better_elements, [i])
		else if (element_distance[i] < element_distance[better_elements[0]]) // se for menor que o anterior
			better_elements = [i]
		else if (element_distance[i] == element_distance[better_elements[0]]) // se for igual o anterior
			better_elements = array_concat(better_elements, [i])
	}
	
	return better_elements
	
	
}
