/// @description Insert description here
// You can write your code in this editor

if global.midTransition == false {
	if place_meeting(x,y,oCursor) {
		
		with oWardrobeManager {
			if page < pageCount {
				page++;	
			}
		}
		audio_play_sound(Button_click_passive_snd,1,false);
		
	}
}


