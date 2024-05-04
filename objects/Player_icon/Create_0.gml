/// @description Insert description here
// You can write your code in this editor

image_xscale = 2;
image_yscale = 2;
setSprite = true;

shakeOnce = true;

setSpriteFunc = function(appearSprite_, switchSide_) {
	
	if setSprite {
		sprite_index = appearSprite_;
		setSprite = false;
	}
	
	if image_index == 3 {
		if shakeOnce {
			audio_play_sound(Player_appear,1,false);
			oCamera.beginShake(true,15);
			shakeOnce = false;
		}
	}
	
	if image_index >= image_number - 1 {
		if switchSide_ == false {
			image_xscale = 2;
		} else {
			image_xscale = -2;	
		}
		image_index = 0;
		sprite_index = global.playerSprite;
	}
	
}


















