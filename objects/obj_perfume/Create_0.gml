//tempo das instruções
timer_instruction = 0;
tempo_instruction = 600;

intervalo = 600; //10 segundos

solta_aroma = function(){
	
	switch(dir)
	{
		case "direita":
		{
			var _aroma_direita = instance_create_layer(x, y, "Presentes", obj_aroma_direita);
			_aroma_direita.hspeed = 1.6;
		}
		break;
		
		case "esquerda":
		{
			var _aroma_esquerda = instance_create_layer(x, y, "Presentes", obj_aroma_esquerda);	
			_aroma_esquerda.hspeed = -1.6;
		}
		break;
	}
}