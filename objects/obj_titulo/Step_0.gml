//Animando o texto usando o efeito de  curva senoidal

//definido o valor da distancia percorrida pelo objeto em pixels
var _distancia = 15;

//definindo o valor do seno - que varia de -1 a 1
/* no caso querendo que ele seja sempre positivo ele vai variar de 0 a 1,
assim ele percorre apenas 15 pixels para cima ao inves de 15 para cima e 15 para baixo*/

var _valor = sin(freq * get_timer()/1000000+1)/2;

//mudando o valor da posição y do objeto 

y = ystart + (_distancia * _valor);





/*Efeito de aumentar as letras se passar o mouse sobre elas

var _mouse_sobre = position_meeting(mouse_x,mouse_y,id)

if(_mouse_sobre)
{
	tween(id, "image_xscale", escala_x * 2, tween_animation.elastic, 30);
	tween(id, "image_yscale", escala_y * 2, tween_animation.elastic, 30);
	
}
else
{
	tween(id, "image_xscale", escala_x, tween_animation.elastic, 30);
	tween(id, "image_yscale", escala_y, tween_animation.elastic, 30);
}
*/
