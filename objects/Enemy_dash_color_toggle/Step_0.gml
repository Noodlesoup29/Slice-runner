/// @description Insert description here
// You can write your code in this editor

if global.midTransition == false and oWardrobeManager.currentTab == "effects" {
	if place_meeting(x,y,oCursor) {
		
		if global.enemyEffectColor {
			audio_play_sound(Button_click_passive_snd,1,false);
			global.enemyEffectColor = false;
			exit;
		} else {
			audio_play_sound(Button_click_passive_snd,1,false);
			global.enemyEffectColor = true;
			exit;
		}
		
	}
}
