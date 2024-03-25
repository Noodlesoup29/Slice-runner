/// @description Insert description here
// You can write your code in this editor

var xScale = 8;

image_xscale = lerp(image_xscale, xScale, 0.1);


if image_xscale + 0.2 >= xScale {

	textAlpha = lerp(textAlpha,1,0.1);
	
	if createOnce {
		
		instance_create_depth(x + 110,y ,depth - 1, Play_again_btn);
		instance_create_depth(x + 110,y + 60,depth - 1, Quit_btn);
		
		createOnce = false;
	}

}



















