/// @description Insert description here
// You can write your code in this editor

if place_meeting(x,y,oCursor) {
	if global.tutorial == true {
		global.tutorial = false;
		transitionStart(Tutorial_room,Fade_in,Fade_out);	
	} else {
		transitionStart(Play_game,Fade_in,Fade_out);	
	}
}






















