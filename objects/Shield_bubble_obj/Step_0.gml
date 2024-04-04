/// @description Insert description here
// You can write your code in this editor

x = follow.x;
y = follow.y;


if delete_ == false {
	image_index = follow.shieldCount;
	myImgAlph = lerp(myImgAlph,1,0.1);
} else {
	
	if oneTime {
		image_index = 0;
		oneTime = false;
	}
	
	sprite_index = Shield_bubble_collapse;
	
	if image_index >= image_number - 1 {
		instance_destroy();	
	}
	
}