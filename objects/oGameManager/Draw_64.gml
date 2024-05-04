/// @description Insert description here
// You can write your code in this editor

if currentGameState == gameState.Play {
	
	var dashUIoffsetX = (52) * 2;
	var dashUIoffsetY = (21) * 2;
	var dashUIWidth = (69) * 2;
	var dashUIHeight = (21) * 2;
	var dashBarAmtPerc = oPlayer.dashCoolDown / global.dashTimerMax;
	var dashEndColor = #64D88C;
	dashUIAmt = lerp(dashUIAmt, dashUIWidth * (dashBarAmtPerc), 0.2);
	dashUIColor = merge_color(dashUIColor,dashEndColor, 0.05);
	
	draw_sprite_ext(Dash_ui,0,0,0,2,2,0,c_white,global.UIAlpha);
	draw_sprite_ext(Dash_inner_ui,0,dashUIoffsetX,dashUIoffsetY,dashUIAmt,dashUIHeight,0,dashUIColor,global.UIAlpha);
	draw_sprite_ext(Dash_ui_sections,0,0,0,2,2,0,c_white,global.UIAlpha);
	
	draw_sprite_ext(Coin_ui,0,0,0,2,2,0,c_white,global.UIAlpha);
	draw_set_halign(fa_right);
	draw_set_valign(fa_center);
	draw_text_transformed((room_width - 59) * 2,60,string(coinsCollected) + "x",2,2,0);
	
}






















