/// @description Insert description here
// You can write your code in this editor

if currentGameState == gameState.Play {
	
	var dashUIoffsetX = (52) * 2;
	var dashUIoffsetY = (21) * 2;
	var dashUIWidth = (69) * 2;
	var dashUIHeight = (21) * 2;
	var dashBarAmtPerc = abs(global.dashTimerMax - oPlayer.dashCoolDown) / global.dashTimerMax;
	var dashEndColor = #64D88C;
	dashUIAmt = lerp(dashUIAmt, dashUIWidth * (dashBarAmtPerc), 0.2);
	dashUIColor = merge_color(dashUIColor,dashEndColor, 0.05);
	
	draw_sprite_ext(Dash_ui,0,0,0,2,2,0,c_white,global.UIAlpha);
	draw_sprite_ext(Dash_inner_ui,0,dashUIoffsetX,dashUIoffsetY,dashUIAmt,dashUIHeight,0,dashUIColor,global.UIAlpha);
	
}






















