/// @description Insert description here
// You can write your code in this editor

if delete_ == false {
	image_alpha = lerp(image_alpha,0.8,0.1);
} else {
	image_alpha = lerp(0,image_alpha,0.8);	
	if image_alpha < 0 {
		instance_destroy();	
	}
}






















