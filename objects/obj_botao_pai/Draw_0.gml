squiggle_begin();
draw_sprite_ext(sombra,0,x+2,y+2,image_xscale,image_yscale,image_angle,image_blend,0.3)
draw_self();
squiggle_end();

draw_set_font(fonte);
draw_set_valign(1);
draw_set_halign(1);

//sombra
draw_set_colour(c_black);
draw_set_alpha(0.3);
squiggle_draw_text(x+1,y+1,texto);

//texto botao

draw_set_colour(cor);
draw_set_alpha(1);
squiggle_draw_text(x,y,texto);


//Resetando
draw_set_font(-1);
draw_set_halign(-1);
draw_set_valign(-1);
draw_set_alpha(-1);
draw_set_colour(-1);