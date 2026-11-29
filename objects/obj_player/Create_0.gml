//ao ser criado, considera-se que ainda não perdeu 
global.perdeu_player = false;

//variáveis de movimento
hsp = 0;
vsp = 0;
vel = 2;

//timer para ser o intervalo entre o sfx de andar
walk_sound_timer = 0;
walk_sound_tempo = 30;

//a sprite do player ficou pequena...
image_xscale = 1.5;
image_yscale = 1.5;

//variáveis para a animação
anim_vel = 2;
animation = [spr_player, spr_player_walking];