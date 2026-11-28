show_debug_overlay(1);
#region Movimentação
//valores para mover o personagem
hsp = (keyboard_check(ord("D")) - keyboard_check(ord("A"))) * vel;
vsp = (keyboard_check(ord("S")) - keyboard_check(ord("W"))) * vel;

var _correr = keyboard_check(vk_shift);

if (hsp != 0 or vsp != 0)
{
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
	vel = 5;	
}
else
{
	vel = 2;
}
#endregion