// Clicar na carta
if (!global.player_ready)
{
	if (mouse_check_button_pressed(mb_left))
	{
		for (var i = 0; i < array_length(global.player_hand); i++)
		{
			var choosen_card = global.player_hand[i]
			if (choosen_card.selected)
			{
				choosen_card.played = true
				
				// COLOCAR CARTA NA MESA
				var inst_card_space = get_inst_by_property(obj_card_space, "owner", obj_player_controller)
				
				// coloca carta na posição inicial antes de começar animação
				choosen_card.x = choosen_card.initial_x
				choosen_card.y = choosen_card.initial_y
				
				if (inst_card_space != noone)
				{
					choosen_card.target_x = inst_card_space.x
					choosen_card.target_y = inst_card_space.y
				}
				else
				{
					choosen_card.target_x = x
					choosen_card.target_y = y
				}
				
				// jogador está pronto
				global.player_ready = true
				break
			}
		}
	}
}
