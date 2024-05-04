/// @description Insert description here
// You can write your code in this editor

if global.midTransition == false {
	if place_meeting(x,y,oCursor) {
		audio_play_sound(Button_click_snd,1,false);
		transitionStart(Settings_room,Fade_in,Fade_out);	
	}
}






















