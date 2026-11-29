draw_self();

if (tem_instrucao == true)
{	
	hspeed = 2; 
	//definindo a fonte
	draw_set_font(fnt_instructions);
	//alinhando o texto
	draw_set_halign(1);
	draw_set_valign(1);
	
	//texto
	draw_text(x, y+20, "Meias :(");
	
	//resetando draw sets
	draw_set_font(-1);
	draw_set_halign(-1);
	draw_set_valign(-1);	
}