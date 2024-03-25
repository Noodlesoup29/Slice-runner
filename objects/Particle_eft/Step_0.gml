/// @description Insert description here
// You can write your code in this editor
timer--;

if timer < 0 {
image_alpha *= .90;
}

if speed > 1 {
speed *= .95;	
} else {
speed = 1;	
}

if image_alpha < 0 {
	instance_destroy(self);	
}




















