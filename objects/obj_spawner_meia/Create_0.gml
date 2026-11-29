condition_to_stop_game();
//variável de intervalo entre os spawns
timer_spawn_meia = 0;

//velocidade das meias
vel_meia = 5;

//método para spawn desse objeto
spawn_y = function(min_vel, max_vel, minor_x_position_spawn, major_x_position_spawn){
	
		if (timer_spawn_meia <= 0)
		{
			//aleatorizando as posições de spawn
			randomise();
			var _spawn_place_x = random_range(minor_x_position_spawn, major_x_position_spawn);
			
			//criando a meia
			var _meia = instance_create_layer(_spawn_place_x, y, "Presentes", obj_meia);
			_meia.vspeed = vel_meia;
			
			//iniciando o intervalo entre os spawns
			timer_spawn_meia = intervalo;
		}
}

spawn_x = function(min_vel, max_vel, minor_y_position_spawn, major_y_position_spawn){
	
		if (timer_spawn_meia <= 0)
		{
			//aleatorizando as posições de spawn
			randomise();
			var _spawn_place_y = random_range(minor_y_position_spawn, major_y_position_spawn);
			
			//criando a meia
			var _meia = instance_create_layer(x, y, "Presentes", obj_meia);
			_meia.hspeed = vel_meia;
			
			//iniciando o intervalo entre os spawns
			timer_spawn_meia = intervalo;
		}
}