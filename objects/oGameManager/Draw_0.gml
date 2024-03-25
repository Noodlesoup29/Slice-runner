/// @description Insert description here
// You can write your code in this editor
draw_set_halign(fa_center);
if currentGameState == gameState.Menu or currentGameState == gameState.Initialize{
	draw_text_ext_transformed_color(room_width/2,20,"Click the screen to begin!", 15, 500, 1, 1, 0,c_white,c_white,c_white,c_white,beginAlpha);
}

if currentGameState == gameState.Play {
	draw_text_ext_transformed_color(room_width/2,20,string(myScore), 15, 500, 1, 1, 0,c_white,c_white,c_white,c_white,global.UIAlpha);
}



















