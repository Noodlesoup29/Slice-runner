/// @description Insert description here
// You can write your code in this editor

if !instance_exists(follow) {
	instance_destroy();
	exit;
}

x = follow.x;
y = follow.y;

timer--;

if timer < 0 {
	delete_ = true;	
}

if delete_ == false {
	
	image_alpha = lerp(image_alpha,1,0.1);
	
} else {
	
	image_alpha = lerp(0,image_alpha,0.8);
	
	
	if image_alpha < 0.01 {
		instance_destroy();	
	}
	
}