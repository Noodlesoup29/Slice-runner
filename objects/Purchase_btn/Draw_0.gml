/// @description Insert description here
// You can write your code in this editor

draw_self();

textCenter();

if follow != noone {
	if follow.purchased == false {
		draw_text(x,y,"$" + string(myCost));
	}
	
	if follow.purchased {
		image_index = 1;
	}
}


