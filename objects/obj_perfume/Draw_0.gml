draw_self();
//instruções da partida 1
timer_instruction++;
if (tem_instrucao == true and timer_instruction < tempo_instruction)
{	
	//definindo a fonte
	draw_set_font(fnt_instructions);
	//alinhando o texto
	draw_set_halign(1);
	draw_set_valign(1);
	
	//texto
	draw_text(x, y+20, "Um perfume \nestranho...");
	
	//resetando draw sets
	draw_set_font(-1);
	draw_set_halign(-1);
	draw_set_valign(-1);	
}