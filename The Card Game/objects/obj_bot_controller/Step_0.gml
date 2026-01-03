if (!global.bot_ready)
{
	play_timer_count += delta_time

	// joga a carta
	if (play_timer_count >= play_timer_value)
	{
		var choosen_card = choose_card()
	
		// COLOCAR CARTA NA MESA
		var inst_card_space = get_inst_by_property(obj_card_space, "owner", obj_bot_controller)

		if (inst_card_space != noone)
		{
			choosen_card.target_x = inst_card_space.x
			choosen_card.target_y = inst_card_space.y
		}
		else
		{
			choosen_card.x = x
			choosen_card.y = y
		}
		
		choosen_card.depth = -1000
		choosen_card.played = true
		global.bot_ready = true
	
		play_timer_count = 0
	}
}

// define timer para faltar 3s ou menos quando player joga
if (!has_run && global.player_ready && !global.bot_ready)
{
	if (play_timer_value - play_timer_count > 3_000_000)
		play_timer_count = play_timer_value - 3_000_000
	has_run = true
}

if (global.round_end)
{
	play_timer_value = irandom_range(5, 15) * 1_000_000 // entre 5 e 15 segundos
	player_timer_count = 0
	has_run = false
}
