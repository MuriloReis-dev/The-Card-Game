/// @description Retorna a pontuação de um round
/// @param player_card Carta jogada pelo player
/// @param bot_card Carta jogada pelo bot
function resolve_round(player_card, bot_card)
{
	var result = undefined;
	
	var player_element = player_card.element;
    var bot_element = bot_card.element;

    // Mesmo elemento → compara número
    if (player_element == bot_element)
    {
        if (player_card.number > bot_card.number)
			result = {winner: obj_player_controller, element: player_element};
        else if (player_card.number < bot_card.number)
			result = {winner: obj_bot_controller, element: bot_element};
        else
			result = "draw";
    }
	else
	{
	    if (global.element_wins[player_element] == bot_element)
	        result = {winner: obj_player_controller, element: player_element};
	    else
	        result = {winner: obj_bot_controller, element: bot_element};
	}
	return result;
}