draw_self();
//desenhando font
draw_set_font(fnt_subtitulo);

//alinhamento
draw_set_halign(1);
draw_set_valign(1);

//sombra
draw_set_colour(c_black);
draw_set_alpha(0.3);
squiggle_draw_text_transformed(x+3,y+3,titulo,2,2,0);

//desenhando o titulo

draw_set_colour(cor);
draw_set_alpha(1);
squiggle_draw_text_transformed(x,y,titulo,2,2,0);



//Resetando
draw_set_font(-1);
draw_set_halign(-1);
draw_set_valign(-1);
draw_set_alpha(-1);
draw_set_colour(-1);