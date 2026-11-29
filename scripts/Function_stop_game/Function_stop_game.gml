function condition_to_stop_game(){
	
	//só roda se não estiver tendo instruções ou transições
	if (global.instruction == true or global.transition == true) { exit; }
}