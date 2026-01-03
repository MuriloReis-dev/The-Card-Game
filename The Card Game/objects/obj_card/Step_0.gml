selected = false

// quando o target position mudar
if (target_x != initial_x || target_y != initial_y)
	on_position = false

if (!on_position)
	draw_animation(target_x, target_y) // animação de draw
else if (discarted)
	played = false
else if (!is_score) // ativa funcionamento caso não seja score
{
	var mx = device_mouse_x(0);
	var my = device_mouse_y(0);

	// a instância que está no topo sob o mouse
	var top_inst = noone
	var top_card_layer = 999999
	with (obj_card) // AVISO: PODE DAR PROBLEMAS DE OTIMIZAÇÂO
	{
		if (point_in_rectangle(mx, my, bbox_left, bbox_top, bbox_right, bbox_bottom))
		{
			if (initial_depth < top_card_layer)
			{
				top_card_layer = initial_depth
				top_inst = id
			}
		}
	}

	if (!played)
	{
		if (top_inst == id)
		{
			y = initial_y - 75;
			depth = -1000;
			selected = true
		}
		else
		{
			y = initial_y;
			x = initial_x;
			depth = initial_depth;
		}
	}
}
