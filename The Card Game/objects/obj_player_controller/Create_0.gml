/* VARIÀVEIS DE INSTÂNCIA
	Nenhuma variável de instância
*/

for (var i = 0;i < global.max_cards_in_hand;i++)
{
	var card_inst = draw_card(x + i * 768, y) // compra a carta
	
	// Pega a primeira instância de obj_hand_space onde owner é obj_player_controller
	var inst_hand_space = get_inst_by_property(obj_hand_space, "owner", obj_player_controller)
	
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
	
	card_inst.is_player = true // diz se é player ou bot
	
	card_inst.initial_depth = -i
	card_inst.depth = card_inst.initial_depth
	
	global.player_hand = array_concat(global.player_hand, [card_inst]) // adiciona carta na mão do player
}
