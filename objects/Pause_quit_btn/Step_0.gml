/// @description Insert description here
// You can write your code in this editor

if global.midTransition == false and Pause_manager.delete_ == false{
	if place_meeting(x,y,oCursor) {
		audio_play_sound(Button_click_snd,1,false);
		transitionStart(Menu,Fade_in,Fade_out);
	}
}

image_alpha = Pause_manager.textAlpha;










