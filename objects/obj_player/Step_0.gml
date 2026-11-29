//Aqui é para quando o player estiver desaparecendo quando perde
if (image_alpha < 1) { instance_destroy(); }

//show_debug_overlay(1);
if (global.perdeu_player == true) { exit; }
#region Movimentação
//valores para mover o personagem
hsp = (keyboard_check(ord("D")) - keyboard_check(ord("A"))) * vel;
vsp = (keyboard_check(ord("S")) - keyboard_check(ord("W"))) * vel;

var _correr = keyboard_check(vk_shift);

if (hsp != 0 or vsp != 0)
{
	//animações:
	if (hsp > 0)
	{
		sprite_index = animation[1];
		image_speed = anim_vel;
		image_xscale = 1.5;
	}
	if (hsp < 0)
	{
		sprite_index = animation[1];
		image_speed = anim_vel;
		image_xscale = -1.5;
	}
	if (vsp < 0 or vsp > 0)
	{
		sprite_index = animation[1];
		image_speed = anim_vel;
	}
	//tocando o som se for menor ou igual a zero
	if (walk_sound_timer <= 0)
	{
		sfx(sfx_walking, 2, 1, 1.6);
		walk_sound_timer = walk_sound_tempo;
	}
	walk_sound_timer--;
	
	//pegando a direção
	dir = point_direction(0, 0, hsp, vsp);
	//movendo para aquela direção
	moveX = lengthdir_x(vel, dir);
	moveY = lengthdir_y(vel, dir);
	
	x += moveX;
	y += moveY;
}
else
{
	//se estiver parado, fica na animação de parado
	sprite_index = animation[0];
	image_speed = anim_vel;
}

//correndo
if (_correr)
{
	//a animação fica mais rápida
	anim_vel = 3;
	//a velocidade aumenta
	vel = 4;
	//o sfx de andar aumenta o ritimo
	walk_sound_tempo = 20;
}
else
{
	anim_vel = 2;
	vel = 2;
	walk_sound_tempo = 30;
}
#endregion

//impedindo que saia da room
x = clamp(x, 20, room_width-20);
y = clamp(y, 20, room_height-20);