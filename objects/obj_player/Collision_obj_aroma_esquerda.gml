//só é derrotado se o aroma puder derrotar
if (obj_aroma_direita.derrota_player == false or global.ganhou == true) { exit; }
sfx(sfx_perdeu, 6, 1, 1);
global.perdeu_player = true;
image_alpha -= 0.09;
global.destino = rm_perfume;