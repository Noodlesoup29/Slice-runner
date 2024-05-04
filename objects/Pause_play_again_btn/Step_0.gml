/// @description Insert description here
// You can write your code in this editor

if global.midTransition == false and Pause_manager.delete_ == false{
	if place_meeting(x,y,oCursor) {
		raiseSound();
		audio_play_sound(Button_click_snd,1,false);
		Pause_manager.delete_ = true;
	}
}

image_alpha = Pause_manager.textAlpha;




















