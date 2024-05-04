/// @description Insert description here
// You can write your code in this editor

x -= global.globalSpeed;

image_alpha *= 0.8;

if global.playerSprite == Tv_spr {
	image_xscale = -1;	
}

if image_alpha <= 0 {
	instance_destroy();	
}






















