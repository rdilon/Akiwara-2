//Efeito de deformação incial

image_xscale=0;
image_yscale=0;

tween(id, "image_xscale", 1, tween_animation.elastic, 30);
tween(id, "image_yscale", 1, tween_animation.elastic, 30);

texto = "testando 1, 2, 3..."

//Atualizando o texto

atualiza_texto = function(_texto)
{
	texto = _texto;
	
	//Deformando
	image_xscale=0.5;
	image_yscale=0.5;
	
	tween(id, "image_xscale", 1, tween_animation.elastic, 30);
	tween(id, "image_yscale", 1, tween_animation.elastic, 30);
}