/// @description Insert description here
// You can write your code in this editor
timer--;

x -= global.globalSpeed;

image_angle += 5;	

if timer < 0 {
image_alpha *= .90;
}

speed *= .95;	

if image_alpha < 0 {
	instance_destroy(self);	
}




















