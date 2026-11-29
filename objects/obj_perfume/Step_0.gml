condition_to_stop_game();
//diminuíndo o timer do intervalo
intervalo--;

//se chegar em zero ele cria o aroma
if (intervalo <= 0)
{
	//som da borrifada
	sfx(sfx_perfume, 2, 1, 1.2);
	
	solta_aroma();
	
	//reinicia o timer
	intervalo = 600;
}