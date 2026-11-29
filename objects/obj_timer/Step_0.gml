condition_to_stop_game();
//diminuíndo o tempo em frames
tempo_frame--;
//arrendondando o valor para aparecer em segundos
tempo_display = round(tempo_frame/60);

if (tempo_display < 0)
{
		show_message("acabou");
}