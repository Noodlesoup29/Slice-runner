/// @description Insert description here
// You can write your code in this editor


if sprite_index == Appear_spr {
	
	if image_index == 3 {
		if shakeOnce {
		oCamera.beginShake(true,15);
		shakeOnce = false;
		}
	}
	
	if image_index >= image_number - 1 {
	image_index = 0;
	sprite_index = Player_spr;
	}
	
}



















