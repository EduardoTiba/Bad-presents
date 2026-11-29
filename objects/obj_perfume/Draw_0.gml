draw_self();
//instruções da partida 1
if (tem_instrucao == true)
{
	global.instruction = true;
	
	//definindo a fonte
	draw_set_font(fnt_instructions);
	//alinhando o texto
	draw_set_halign(1);
	draw_set_valign(1);
	
	//texto
	draw_text(x, y+20, "Um perfume estranho...");
	
	//resetando draw sets
	draw_set_font(-1);
	draw_set_halign(-1);
	draw_set_valign(-1);	
	
	
}

//saindo da instrução
if (global.instruction == true and keyboard_check(vk_enter))
{
	tem_instrucao = false;
	global.instruction = false;
}
	