var card_element = info.element
var card_number = info.number

var number_color

switch (card_element) {
	case CARD_ELEMENT.FIRE:
		number_color = c_red;
		break;
	case CARD_ELEMENT.WATER:
		number_color = c_blue;
		break;
	case CARD_ELEMENT.SNOW:
		number_color = c_gray;
		break;
}

// desenha a carta
if ((!played && is_player ) || (played && global.round_end) || discarted || is_score)
//if true
{
	draw_sprite_ext(
		spr_card_elements,
		card_element,
		x,
		y,
		image_xscale,
		image_yscale,
		image_angle,
		c_white,
		image_alpha)

	if (!is_score)
	{
		// desenha o número
		draw_sprite_ext(
			spr_numbers,
			card_number - 1,
			x,
			y,
			image_xscale,
			image_yscale,
			image_angle,
			number_color,
			image_alpha)
	}
}
else
{
	draw_self()
}

//draw_text(x, y-64, id)
