//se o player já ganhou, ele não pode mais perder
if (global.ganhou == true) { exit; }
sfx(sfx_perdeu, 6, 1, 1);
global.perdeu_player = true;
image_alpha -= 0.09;
global.destino = rm_meia;