function tem_transicao(){
	global.transition = true;	
}

function muda_room(){
	room_goto(global.destino);
}

function sem_transicao(){
	global.transition = false;
}

function acaba_sequence(){
	sequence_destroy(sq_tutorial);	
}