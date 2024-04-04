/// @description Insert description here
// You can write your code in this editor

if timer > 0 {
	
	image_alpha = lerp(image_alpha,1,0.1);
	
	timer--;
} else {
	
	image_alpha = lerp(0,image_alpha,0.8);
	
	if image_alpha <= 0 {
		follow.nextPartExt(360);
		instance_destroy();	
	}
	
}














