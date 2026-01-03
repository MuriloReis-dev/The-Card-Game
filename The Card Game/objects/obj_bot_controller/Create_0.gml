/* VARIÀVEIS DE INSTÂNCIA
	== Boolean ==
	has_run: verifica se um bloco já foi executado
	
	== Real ==
	play_timer_value: valor do timer para jogar a carta
	play_timer_count: contagem para o timer
*/

has_run = false

play_timer_value = irandom_range(5, 15) * 1_000_000 // entre 5 e 15 segundos
play_timer_count = 0

for (var i = 0;i < global.max_cards_in_hand;i++)
{
	var card_inst = draw_card(x + i * 768, y) // compra a carta
	card_inst.x = x + i * 768
	
	// Pega a primeira instância de obj_hand_space onde owner é obj_bot_controller
	var inst_hand_space = get_inst_by_property(obj_hand_space, "owner", obj_bot_controller)
	
	if (inst_hand_space != noone)
	{
		card_inst.target_x = inst_hand_space.x + i * 96
		card_inst.target_y = inst_hand_space.y
	}
	else
	{
		card_inst.target_x = x + i * 96
		card_inst.target_y = y
	}
	
	card_inst.is_player = false // diz se é player ou bot
	
	card_inst.initial_depth = -i
	card_inst.depth = card_inst.initial_depth
	
	global.bot_hand = array_concat(global.bot_hand, [card_inst])
}