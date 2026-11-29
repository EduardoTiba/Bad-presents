show_debug_overlay(1);
condition_to_stop_game();
#region Movimentação
//valores para mover o personagem
hsp = (keyboard_check(ord("D")) - keyboard_check(ord("A"))) * vel;
vsp = (keyboard_check(ord("S")) - keyboard_check(ord("W"))) * vel;

var _correr = keyboard_check(vk_shift);

if (hsp != 0 or vsp != 0)
{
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

//correndo
if (_correr)
{
	//a velocidade aumenta
	vel = 5;
	//o sfx de andar aumenta o ritimo
	walk_sound_tempo = 20;
}
else
{
	vel = 2;
	walk_sound_tempo = 30;
}
#endregion