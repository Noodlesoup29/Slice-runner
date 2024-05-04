/// @description Insert description here
// You can write your code in this editor

textCenter();

//draw_text(20,20,y);

draw_text_transformed(x,y + (0 * 20), "Credits", 2, 2, 0);
draw_text_transformed(x,y + (3 * 20), "Noodlesoup29: Programmer and sound designer", 1, 1, 0);
draw_text_transformed(x,y + (6 * 20), "Vivity: Sound designer and music composer", 1, 1, 0);
draw_text_transformed(x,y + (9 * 20), "Asset bundle used: (Click me)", 1, 1, 0);
myUrl.x = x;
myUrl.y = y + (9 * 20);

draw_text_ext_transformed(x,y + (14 * 20),"This game was made with GameMaker Studio 2 under the FREE LICENCE and is DISTRIBUTED FOR FREE and is scriticly meant for NON-COMMERCIAL purposes", 20, 300, 1,1,0);
draw_text_ext_transformed(x,y + (18 * 20),"Distribution of this game is PROHIBITED", 15, 300, 1,1,0);

draw_text_transformed(x,y + (30 * 20), "Thanks for playing!", 2, 2, 0);