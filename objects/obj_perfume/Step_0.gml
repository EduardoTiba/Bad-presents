//diminuíndo o timer do intervalo
intervalo--;

//se chegar em zero ele cria o aroma
if (intervalo <= 0)
{
	solta_aroma();
	
	//reinicia o timer
	intervalo = 600;
}