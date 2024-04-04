/// @description Insert description here
// You can write your code in this editor

if mouse_check_button(mb_left) {
	if pressCheck {
		x = mouse_x;
		y = mouse_y;
		pressCheck = false;
	} else {
		x = -1;
		y = -1;
	}
} else {
	pressCheck = true;
	x = -1;
	y = -1;
}






















