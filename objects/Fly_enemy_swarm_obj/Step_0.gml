/// @description Insert description here
// You can write your code in this editor

if delete_ == false {
	
	image_alpha = lerp(image_alpha,1,0.1);
	
	timer--;
	
	if timer < 0 {
		follow.beginFly = true;
		delete_ = true;	
	}
	
} else {
	image_alpha = lerp(0,image_alpha, 0.8);
	
	if image_alpha <= 0 {
		instance_destroy();	
	}
	
}























