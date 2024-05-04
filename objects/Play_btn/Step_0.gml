/// @description Insert description here
// You can write your code in this editor

if global.midTransition == false {
	if place_meeting(x,y,oCursor) {
		if global.tutorial == true {
			transitionStart(Tutorial_room,Fade_in,Fade_out);	
		} else {
			transitionStart(Play_game,Fade_in,Fade_out);	
		}
		audio_play_sound(Button_click_snd,1,false);
	}
}














