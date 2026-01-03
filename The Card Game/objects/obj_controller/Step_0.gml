// define perdedor e vencedor
if (global.player_ready && global.bot_ready)
{
	var player_card = noone
	var bot_card = noone
	
	if (!global.round_end)
	{
		global.round_end = true
		
		// procura as cartas selecionadas
		for (var i = 0; i < array_length(global.player_hand); i++) // verifica mão do player
		{
			var card = global.player_hand[i];
			if (card.played)
			{
			    player_card = card.info;
			    break;
			}
		}
		
		for (var i = 0; i < array_length(global.bot_hand); i++) // verifica mão do bot
		{
			var card = global.bot_hand[i];
			if (card.played)
			{
			    bot_card = card.info;
			    break;
			}
		}
		
		// cria texto winner
		if (resolve_round(player_card, bot_card).winner == obj_player_controller)
			instance_create_layer(1174, 316, "Instances", obj_winner_text)
		else if (resolve_round(player_card, bot_card).winner == obj_bot_controller)
			instance_create_layer(348, 316, "Instances", obj_winner_text)
	}
	
	if (keyboard_check_pressed(vk_tab))
	{
		if (player_card != noone && bot_card != noone)
			show_debug_message(resolve_round(player_card, bot_card))
	}
	
	// resetar round
	if(keyboard_check_pressed(vk_enter))
		reset_round();
	
	// verifica se alguém venceu o jogo
	var player_scoring_elements = 0 // conta quantos elementos diferentes player tem em pontuação
	var bot_scoring_elements = 0 // conta quantos elementos diferentes bot tem em pontuação
	for (var i = 0; i < CARD_ELEMENT.COUNT; i++)
	{
		if (global.player_score[i] > 0)
			player_scoring_elements++
		if (global.bot_score[i] > 0)
			bot_scoring_elements++
		
		if (global.player_score[i] == 3 || player_scoring_elements == 3 ||
			global.bot_score[i] == 3 || bot_scoring_elements == 3)
			room_goto(rm_game_end)
	}
}
if (keyboard_check_pressed(vk_space))
{
	show_debug_message(choose_card())
}