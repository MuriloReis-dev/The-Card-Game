draw_self()
draw_set_font(fnt_all)

image_index = selected ? 1 : 0

switch (dificult)
{
	case 0:
		draw_text_ext_transformed(x + 20, y + 15, "Fácil", 10, 200, 4, 4, 0);
		break;
	case 1:
		draw_text_ext_transformed(x + 20, y + 15, "Médio", 10, 200, 4, 4, 0);
		break;
	case 2:
		draw_text_ext_transformed(x + 20, y + 15, "Difícil", 10, 200, 4, 4, 0);
		break;
	case 3:
		draw_text_ext_transformed(x + 20, y + 15, "Impossivel", 10, 200, 4, 4, 0);
		break;
}
