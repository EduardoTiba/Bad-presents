//toca a música ao entrar na room seleção
if (room == rm_selecao and music == false)
{
	music = true;
	audio_play_sound(snd_partida, 5, true);	
}
//não toca som na room do menu
if (room == rm_menu)
{
	audio_stop_all();
	music = false;
}