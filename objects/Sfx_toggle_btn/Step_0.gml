/// @description Insert description here
// You can write your code in this editor


if global.midTransition == false {
	if place_meeting(x,y,oCursor) {
		if global.sfxOn {
			global.sfxOn = false;	
			exit;
		} else {
			global.sfxOn = true;
			exit;
		}
	}
}