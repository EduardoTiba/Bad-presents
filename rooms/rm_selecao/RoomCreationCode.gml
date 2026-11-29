global.ganhou = false;
/* Sempre ao retornar na room de seleção, o jogo vai considerar como se não tivesse ganho
nenhum level ainda */
if (global.transition == true) { exit; }
layer_sequence_create("Transicao", 0, 0, sq_fade_in);