selected = false

var mx = device_mouse_x(0);
var my = device_mouse_y(0);

// a instância que está no topo sob o mouse
if (point_in_rectangle(mx, my, bbox_left, bbox_top, bbox_right, bbox_bottom))
	selected = true


if (selected)
{
	if (mouse_check_button_pressed(mb_left))
	{
		global.game_dificult = dificult
		room_goto(rm_game)
	}
}