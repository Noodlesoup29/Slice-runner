/// @description Insert description here
// You can write your code in this editor

if timer > 0 {
timer--;	
} else {

	if doOnce {
	instance_create_layer(room_width/2, room_height/2 - 10,"Instances", Player_icon);
	doOnce = false;
	}

}






















