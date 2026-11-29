//variáveis para as intruções
timer_instruction = 0; 
tempo_instruction = 660;

//esse objeto sempre virá por cima

//variáveis para o estado de "carregando"
timer_carregando = 0;
tempo_carregando = 120;

//variáveis para o estado de "atirando"
//limites para os tiros
ja_atirados = 0;
limite = 4;
//intervalo
timer_tiro = 0;
tempo_tiro = 60;

//variáveis para o estado de "saindo"
little_knockback_timer = 0;
little_knockback_tempo = 30;

//iniciando a máquina de estados
estado = "chegando";

state_machine = function(){
	
	switch(estado)
	{
		case "chegando":
		{
			//descerá até a posição 80 do eixo y
			vspeed = 1;
			if (y >= 80)
			{
				vspeed = 0;
				estado = "carregando";
			}
		}
		break;
		
		case "carregando":
		{
			//ficará 2 segundos carregando
			timer_carregando++;
			
			//tremedeira
			shake = choose(-1, 1);
			x += shake;
			
			if (timer_carregando >= tempo_carregando)
			{
				timer_carregando = 0;
				estado = "atirando";
			}
		}
		break;
		
		case "atirando":
		{
			//vai atirar 4 vezes e depois vai embora
			if (ja_atirados < limite and timer_tiro <= 0)
			{
				//criando os três tiros que sairão simultâneamente
				var _pedrinha_esquerda = instance_create_layer(x, y, "Presentes", obj_pedrinhas);
				_pedrinha_esquerda.direction = 225;
				_pedrinha_esquerda.image_angle = 225;
				_pedrinha_esquerda.speed = 4;
				
				var _pedrinha_meio = instance_create_layer(x, y, "Presentes", obj_pedrinhas);
				_pedrinha_meio.direction = 270;
				_pedrinha_meio.image_angle = 270;
				_pedrinha_meio.speed = 4;
				
				var _pedrinha_direita = instance_create_layer(x, y, "Presentes", obj_pedrinhas);
				_pedrinha_direita.direction = 315;
				_pedrinha_direita.image_angle = 315;
				_pedrinha_direita.speed = 4;
				
				//ao atirar, aumenta o valor de tiros já atirados...
				ja_atirados++;
				//e o timer inicia
				timer_tiro = tempo_tiro;
			}
			
			//o timer vai diminuindo
			timer_tiro--;
			
			//quando o limite for atingido, vai para o estado de "saindo"
			if (ja_atirados >= limite)
			{
				estado = "saindo";
			}
		}
		break;
		
		case "saindo":
		{
			little_knockback_timer++;
			if (little_knockback_timer < little_knockback_tempo)
			{
				//ele desce um pouco
				vspeed = 1;
			}
			
			//ao dar o tempo, ele sai da tela e é destruído
			if (little_knockback_timer >= little_knockback_tempo)
			{
				vspeed = -5;	
			}
			
			if (y < -80)
			{
				instance_destroy();
			}
		}
		break;
	}
}