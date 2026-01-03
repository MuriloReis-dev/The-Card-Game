/// @description Reseta um round
function reset_round(){
	// destrói texto winner
	instance_destroy(obj_winner_text)
	
	var found_player_card = false
	var found_bot_card = false
	
	for (var i = 0; i < global.max_cards_in_hand; i++)
	{
		var player_card = found_player_card ? player_card : global.player_hand[i]
		var bot_card = found_bot_card ? bot_card : global.bot_hand[i]
		
		// reseta a mão do player
		if (global.player_hand[i].played)
		{
			found_player_card = true
			
			// compra nova carta
			var new_card = draw_card(obj_player_controller.x, obj_player_controller.y)
			global.player_hand[i] = new_card // atualiza a mão
			
			// busca instância da hand_space
			var inst_hand_space = get_inst_by_property(obj_hand_space, "owner", obj_player_controller)
			
			if (inst_hand_space != noone)
			{
				new_card.target_x = inst_hand_space.x + i * 96
				new_card.target_y = inst_hand_space.y
			}
			else
			{
				new_card.target_x = x + i * 96
				new_card.target_y = y
			}
	
			new_card.is_player = true // diz se é player ou bot
	
			new_card.initial_depth = -i
			new_card.depth = new_card.initial_depth
		}
		
		// reseta a mão do bot
		if (global.bot_hand[i].played)
		{
			found_bot_card = true
			
			// compra nova carta
			var new_card = draw_card(obj_bot_controller.x, obj_bot_controller.y)
			global.bot_hand[i] = new_card // atualiza a mão
			
			// busca instância da hand_space
			var inst_hand_space = get_inst_by_property(obj_hand_space, "owner", obj_bot_controller)
			
			if (inst_hand_space != noone)
			{
				new_card.target_x = inst_hand_space.x + i * 96
				new_card.target_y = inst_hand_space.y
			}
			else
			{
				new_card.target_x = x + i * 96
				new_card.target_y = y
			}
	
			new_card.is_player = false // diz se é player ou bot
	
			new_card.initial_depth = -i
			new_card.depth = new_card.initial_depth
		}
		
		// quando achar as duas
		if (found_player_card && found_bot_card)
		{
			// pega o resultado do round
			var resultado = resolve_round(player_card.info, bot_card.info)
			
			// coloca na mesa de score
			var winning_card = noone
			var loosing_card = noone
			
			var score_table = noone
			var score_card = noone
			if (resultado.winner == obj_player_controller)
			{
				winning_card = player_card; loosing_card = bot_card;
				score_table = get_inst_by_property(obj_score_table, "owner", obj_player_controller)
				
				// cria uma instância para o score
				score_card = instance_create_layer(
					player_card.x,
					player_card.y,
					"Instances",
					obj_card,
					{is_score: true,
					info: player_card.info,
					is_player: true,
					played: true,
					image_xscale: 0.5,
					image_yscale: 0.5,
					depth: -global.player_score[resultado.element]})
				
				score_card.target_y = score_table.y + global.player_score[resultado.element] * 64
				global.player_score[resultado.element] += 1 // adiciona um ponto
			}
			else if (resultado.winner == obj_bot_controller)
			{
				winning_card = bot_card; loosing_card = player_card;
				score_table = get_inst_by_property(obj_score_table, "owner", obj_bot_controller)
				
				score_card = instance_create_layer(
					bot_card.x,
					bot_card.y,
					"Instances",
					obj_card,
					{is_score: true,
					info: bot_card.info,
					is_player: false,
					played: true,
					image_xscale: 0.5,
					image_yscale: 0.5,
					depth: -global.bot_score[resultado.element]})
				
				score_card.target_y = score_table.y + global.bot_score[resultado.element] * 64
				global.bot_score[resultado.element] += 1 // adiciona um ponto
			}
			score_card.target_x = score_table.x + resultado.element * 95
			
			
			// coloca as cartas nos discartes
			winning_card.discarted = true
			winning_card.x = 2016 + array_length(global.discarts) * 16; winning_card.y = 416;
			winning_card.depth = -array_length(global.discarts)
			global.discarts = array_concat(global.discarts, [winning_card])
			
			loosing_card.discarted = true
			loosing_card.target_x = 2016 + array_length(global.discarts) * 16; loosing_card.target_y = 416;
			loosing_card.depth = -array_length(global.discarts)
			global.discarts = array_concat(global.discarts, [loosing_card])
			
			// começa outro round
			global.round_end = false
			global.player_ready = false
			global.bot_ready = false
			
			break;
		}
	}
}
