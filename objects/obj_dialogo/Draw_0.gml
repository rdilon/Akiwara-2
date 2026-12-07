squiggle_begin();

draw_sprite_ext(spr_dialogo_sombra, 0, x+2, y+2, image_xscale ,image_yscale, image_angle, image_blend, 0.5);
draw_self();

squiggle_end();

//desenhando a fonte
draw_set_halign(0);
draw_set_valign(0);
draw_set_font(fnt_balao);

//sombra
draw_set_colour(c_black);
draw_set_alpha(0.3);
squiggle_draw_text_ext_transformed(x+21,y-4,texto,20,260,image_xscale, image_yscale, image_angle);

//desenhando o texto
draw_set_colour(c_black);
draw_set_alpha(1);
squiggle_draw_text_ext_transformed(x+20,y-5,texto,20,260,image_xscale, image_yscale, image_angle);



//Resetando
draw_set_font(-1);
draw_set_halign(-1);
draw_set_valign(-1);
draw_set_alpha(-1);
draw_set_colour(-1);
