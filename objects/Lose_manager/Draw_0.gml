/// @description Insert description here
// You can write your code in this editor

draw_self();

draw_set_halign(fa_center);
draw_text_ext_transformed_color(x,y - 60,"You lost!", 15, 400, 2, 2,0,c_white,c_white,c_white,c_white,textAlpha);

draw_set_halign(fa_left);
draw_text_ext_transformed_color(x - 170,y -10,"Score: " + string(oGameManager.myScore) , 15, 400, 1, 1,0,c_white,c_white,c_white,c_white,textAlpha);
draw_text_ext_transformed_color(x - 170,y + 20,"Highscore: " + string(global.highScore), 15, 400, 1, 1,0,c_white,c_white,c_white,c_white,textAlpha);


draw_text_ext_transformed_color(x - 170,y +60,"Coins: " + string(round(displayCoinAmt)) + stringFix, 15, 400, 1, 1,0,c_white,c_white,c_white,c_white,textAlpha);






















