//esse objeto sempre virá por cima

//variáveis para o estado de carregando
timer_carregando = 0;
tempo_carregando = 120;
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
	}
}