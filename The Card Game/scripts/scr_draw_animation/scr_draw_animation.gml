/// @description Executa animação de movimento
/// @param target_x Coordenada x do ponto final de animação
/// @param target_y Coordenada y do ponto final de animação
function draw_animation(target_x, target_y){
	// direção
	var hdir = target_x > x ? 1 : -1
	var vdir = target_y > y ? 1 : -1
	
	// distância
	var xdist = target_x - initial_x
	var ydist = target_y - initial_y
	var dist = point_distance(initial_x, initial_y, target_x, target_y);
	
	hspd = (xdist / dist) * spd;
    vspd = (ydist / dist) * spd;
	
	// verifica se o próximo frame passa do target
	if ((x + hspd) * hdir >= (target_x) * hdir) // verifica eixo x
	{
		x = target_x
		
		hspd = 0
		
		initial_x = target_x
	}
	if ((y + vspd) * vdir >= (target_y) * vdir) // verifica eixo y
	{
		y = target_y
		
		vspd = 0
		
		initial_y = target_y
	}
	if (x == target_x && y == target_y) // define on_position quando os dois eixos estiverem certos
		on_position = true
	
	// movimento para a animação
	x += hspd
	y += vspd
}