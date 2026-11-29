//tempo desse timer definido em "variables definitions"
timer_spawn = 0;

spawn_pedra = function(x_minor_position_spawn, x_major_position_spawn){
	
	//SE o timer for zero, ele cria a pedra e inicia o timer
	if (timer_spawn <= 0)
	{
		randomise();
		instance_create_layer(random_range(x_minor_position_spawn, x_major_position_spawn), y, "presentes", obj_pedra);
		timer_spawn = tempo_spawn;
	}
}