//só é derrotado se o aroma puder derrotar
if (obj_aroma_direita.derrota_player == false and global.perdeu_player == true) { exit; }
sfx(sfx_perdeu, 6, 1, 1);
//sinalizando que perdeu
global.perdeu_player = true;
image_alpha -= 0.09;