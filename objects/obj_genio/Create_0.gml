limite_inferior=0;
limite_superior=100;
chute=50;

acertei=false;


//Lista de dialogos
indice=0;
dialogo_genio = ["Pense em um número entre 0 e 100", "Pensou?", "Então vamos lá!", "O seu número é o " + string(chute) ]


//configuração da caixa de diálogo
margem_x=95;
margem_y=-35;

caixa = instance_create_layer(x+margem_x, y+margem_y, "genio", obj_dialogo);
//texto da fala vai depender do indice do array
caixa.texto = dialogo_genio[indice];


//funcao para avancar as falas do genio
avanca_dialogo = function()
{
	if(acertei==true)
	{
		game_restart();
		return;
	}
	
	//criando um limite de falas até o ultimo indice
	var _limite = array_length(dialogo_genio) -1;
	
	//se o limite for atingido, ele volta pro inicio
	if (indice >= _limite) return;
	
	//aumenta o indice toda vez que o dialogo avanca lolololoololololololol...
	indice++;
	
	//Não pode passar do limite
	if (indice >= _limite) 
	{
		//para garantir
		indice = _limite;
		
		//Avisa que a layer dos botoes ficam visiveis
		layer_set_visible("botoes", true);
		
	}
	//atualizando o dialogo
	var _txt = dialogo_genio[indice];
	caixa.atualiza_texto(_txt);

}


//Se o chute é menor que 50
menor = function()
{
	//verificando se estou no limite
	var _limite = array_length(dialogo_genio) -1;
	if (indice >= _limite && !acertei)
	{
		//alterando o limite
		limite_superior = chute;
		//calculando novo chute
		chute= round((limite_inferior + limite_superior)/2);
		//atualizando o dialogo
		var _txt = "O seu número é o " + string(chute)
		caixa.atualiza_texto(_txt);
	}
}


//Se o chute é maior que 50
maior = function()
{
	//verificando se estou no limite
	var _limite = array_length(dialogo_genio) -1;
	if (indice >= _limite && !acertei)
	{
		//alterando o limite
		limite_inferior = chute;
		//calculando novo chute
		chute= round((limite_inferior + limite_superior)/2);
		//atualizando o dialogo
		var _txt = "O seu número é o " + string(chute)
		caixa.atualiza_texto(_txt);
	}

}

acertou = function()
{
	//verificando se estou no limite
	var _limite = array_length(dialogo_genio) -1;
	
	if (indice >= _limite && !acertei) 
	{
		
		//atualizando o dialogo
		var _txt = "Acertei! Clique em avançar para jogar\nnovamente."
		caixa.atualiza_texto(_txt);
		acertei=true;	
	
	}
	
	
}