/// @description Insert description here
// You can write your code in this editor

sprite_index = noone;
timer = 60;
mult = .95;
moveSpeed = global.globalSpeed;

image_speed = 0;
image_alpha = 0.8;

function setFade(sprite_index_, length_,fadeMult_, moveSpd_, startAlpha_) {
	sprite_index = sprite_index_;
	timer = length_;
	mult = fadeMult_;
	moveSpeed = moveSpd_
	image_alpha = startAlpha_;
}







