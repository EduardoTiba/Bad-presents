draw_self();

draw_set_font(fnt_botao);
draw_set_halign(1);
draw_set_valign(1);

draw_text(x, y, texto);

draw_set_font(-1);
draw_set_halign(-1);
draw_set_valign(-1)