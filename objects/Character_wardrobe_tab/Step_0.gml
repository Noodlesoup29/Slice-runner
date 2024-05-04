/// @description Insert description here
// You can write your code in this editor

if global.midTransition == false {
	if place_meeting(x,y,oCursor) {
		audio_play_sound(Button_click_passive_snd,1,false);
		oWardrobeManager.switchTab("character");
	}
}




