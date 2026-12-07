/*/Aperta espaço para avançar o dialogo
if (keyboard_check_pressed(vk_space))
{
	avanca_dialogo();
}*/


//Animando o genio

//definido o valor da distancia percorrida pelo objeto em pixels e da frequancia

var _distancia = 20;
var _freq = 2;

//definindo o valor do seno - que varia de -1 a 1
/* no caso querendo que ele seja sempre positivo ele vai variar de 0 a 1,
assim ele percorre apenas 15 pixels para cima ao inves de 15 para cima e 15 para baixo*/

var _valor = sin(_freq * get_timer()/1000000+1)/2;

//mudando o valor da posição y do objeto 

y = ystart + (_distancia * _valor);

caixa.y = y + margem_y;

//Testando se o numero é menor ou maior ou se acertou
//if(keyboard_check_pressed(vk_up)) maior();
//if(keyboard_check_pressed(vk_down)) menor();
