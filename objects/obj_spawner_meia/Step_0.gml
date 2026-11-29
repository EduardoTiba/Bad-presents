//aplicando diferentes ações de spawn dependendo da posição
switch (located_in)
{
	//spawns_verticais
	case "topo":
	{
		//surgindo com a meia e definindo as possíveis velocidades
		spawn_y(4, 6, 32, 800);
	}
	break;
	
	case "baixo":
	{
		spawn_y(-4, -6, 32, 800);
	}
	break;
	
	//spawns horizontais
	case "direita":
	{
		spawn_x(-4, -6, 32, 448);
	}
	break;
	
	case "esquerda":
	{
		spawn_x(4, 6, 32, 448);
	}
	break;
}

timer_spawn_meia--;

//show_debug_message(timer_spawn_meia);