//esse objeto sempre virá por cima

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
			}
		}
		break;
	}
}