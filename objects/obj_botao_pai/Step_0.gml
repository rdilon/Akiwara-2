var _mouse_clica = mouse_check_button_pressed(mb_left);
var _mouse_sobre = position_meeting(mouse_x, mouse_y, id);

//Efeito mouse sobre o botao
if(_mouse_sobre)
{
	tween(id, "image_xscale", escala_x_final, tween_animation.elastic, 30);
	tween(id, "image_yscale", escala_y_final, tween_animation.elastic, 30);
		
	// Efeito de clique
	if(_mouse_clica)
	{
		tween(id, "image_xscale", escala_x_final *2, tween_animation.elastic, 30);
		tween(id, "image_yscale", escala_y_final *2, tween_animation.elastic, 30);
		
		
		//Roda a ação individual do botão
		acao();
	}
}
// Se o mouse está fora do botão, ele volta ao normal
else
{
	tween(id, "image_xscale", escala_x, tween_animation.elastic, 30);
	tween(id, "image_yscale", escala_y, tween_animation.elastic, 30);
}