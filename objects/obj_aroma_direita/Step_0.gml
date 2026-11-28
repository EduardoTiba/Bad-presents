//aumentando a escala 
image_xscale += 0.02;
image_yscale += 0.01;


if (alarm[0] <= 120)
{
	//efeito de desaparecer
	image_alpha -= 0.008;
}

//aqui já não pode mais derrotar o jogador
if (alarm[0] <= 100)
{
	derrota_player = false;
}