/// @description Insert description here
// You can write your code in this editor


if global.midTransition == false {
	if place_meeting(x,y,oCursor) {
		if global.musicOn {
			global.musicOn = false;	
			exit;
		} else {
			global.musicOn = true;
			exit;
		}
	}
}

