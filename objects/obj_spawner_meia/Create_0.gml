//variável de intervalo entre os spawns
timer_spawn_meia = 0;

//velocidade das meias
vel_meia = 5;

//método para spawn desse objeto
spawn_y = function(min_vel, max_vel){
	
		if (timer_spawn_meia <= 0)
		{
			//criando a meia
			var _meia = instance_create_layer(x, y, "Presentes", obj_meia);
			randomise();
			_meia.vspeed = vel_meia;
			
			//iniciando o intervalo entre os spawns
			timer_spawn_meia = intervalo;
		}
}

spawn_x = function(min_vel, max_vel){
	
		if (timer_spawn_meia <= 0)
		{
			//criando a meia
			var _meia = instance_create_layer(x, y, "Presentes", obj_meia);
			randomise();
			_meia.hspeed = vel_meia;
			
			//iniciando o intervalo entre os spawns
			timer_spawn_meia = intervalo;
		}
}