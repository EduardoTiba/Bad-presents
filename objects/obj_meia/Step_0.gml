//Destruíndo-se ao sair da room
if (x > room_width+50 or x < -50 or y > room_height+50 or y < -50)
{
	instance_destroy();
}