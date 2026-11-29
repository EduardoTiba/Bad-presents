//só é derrotado se o aroma puder derrotar
if (obj_aroma_direita.derrota_player == false or global.ganhou == true) { exit; }
sfx(sfx_perdeu, 6, 1, 1);
//sinalizando que perdeu
global.perdeu_player = true;
image_alpha -= 0.09;

//direcionando o jogador para a tela de derrota do perfume
global.destino = rm_perfume;