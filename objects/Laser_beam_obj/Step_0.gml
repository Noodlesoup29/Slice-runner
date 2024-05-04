/// @description Insert description here
// You can write your code in this editor

if !instance_exists(follow) {
	instance_destroy();	
	exit;
}

if bbox_right < -20 {
	instance_destroy();	
	exit;
}

x = follow.x;
if timer <= 0 {

image_alpha = lerp(0, image_alpha, 0.8);

if instance_exists(follow) {
	if image_alpha < 0.01 {
		follow.currentState = 0;
		instance_destroy();
	} 
} else {
	instance_destroy();		
}

} else {
	timer--;
	image_yscale = lerp(image_yscale, 25, 0.1);	
}