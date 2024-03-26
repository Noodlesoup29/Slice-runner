/// @description Insert description here
// You can write your code in this editor

x += moveSpeed;

if timer > 0 {
	timer--;	
} else {
	
	image_alpha *= mult;
	
	if image_alpha <= 0 {
		instance_destroy();	
	}
	
}



















