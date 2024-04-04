/// @description Insert description here
// You can write your code in this editor


draw_set_halign(fa_center);
draw_set_valign(fa_top);

textPart = string_copy(text, 1,charCount);

if global.midTransition == false {
	draw_text_ext_transformed_color(room_width/2 * 2,60 * 2,textPart,15,textWidth,2,2,0,c_white,c_white,c_white,c_white,1);

if instance_exists(oPlayerTutorial) {
	var dashUIoffsetX = (52) * 2;
	var dashUIoffsetY = (21) * 2;
	var dashUIWidth = (69) * 2;
	var dashUIHeight = (21) * 2;
	var dashBarAmtPerc = oPlayerTutorial.dashCoolDown / global.dashTimerMax;
	var dashEndColor = #64D88C;
	dashUIAmt = lerp(dashUIAmt, dashUIWidth * (dashBarAmtPerc), 0.2);
	dashUIColor = merge_color(dashUIColor,dashEndColor, 0.05);
	
	draw_sprite_ext(Dash_ui,0,0,0,2,2,0,c_white,global.UIAlpha);
	draw_sprite_ext(Dash_inner_ui,0,dashUIoffsetX,dashUIoffsetY,dashUIAmt,dashUIHeight,0,dashUIColor,global.UIAlpha);
	draw_sprite_ext(Dash_ui_sections,0,0,0,2,2,0,c_white,global.UIAlpha);
}

}