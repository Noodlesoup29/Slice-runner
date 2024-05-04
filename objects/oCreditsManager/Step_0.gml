/// @description Insert description here
// You can write your code in this editor

if mouse_check_button(mb_any) {
	speed_ = 2;	
} else {
	speed_ = 0.5;	
}

y -= speed_;


if y < -650 {
	transitionStart(Menu,Fade_in,Fade_out);	
}