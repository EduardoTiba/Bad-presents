draw_self();
draw_text(x, y, estado);

if (tem_instrucao == true and timer_instruction < tempo_instruction)
{
	draw_set_font(fnt_instructions);
	draw_set_halign(1);
	draw_set_valign(1);
	
	draw_text(x, y+20, "Uma pedra...");
	
	draw_set_font(-1);
	draw_set_halign(-1);
	draw_set_valign(-1);
}