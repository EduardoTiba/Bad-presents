//se o player perdeu, vem a transição e o destino é a room selecão
if (global.perdeu_player == true)
{
	layer_sequence_create("Transicao", 0, 0, sq_fade_out);
}

//se o player ganhou, vai para a tela de vitória
if (global.ganhou == true)
{
	global.destino = rm_vitoria;
	layer_sequence_create("Transicao", 0, 0, sq_fade_out);
}