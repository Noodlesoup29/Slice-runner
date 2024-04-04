/// @description Insert description here
// You can write your code in this editor

draw_self();
textCenter();

if string_length(myTitle) <= 10 {
	draw_text_ext_transformed(bbox_left + ((bbox_right - bbox_left) / 2), bbox_top + 15,myTitle,15,(bbox_right - bbox_left) + 10,0.7,0.7,0);
} else {
	draw_text_ext_transformed(bbox_left + ((bbox_right - bbox_left) / 2), bbox_top + 15,myTitle,15,(bbox_right - bbox_left) * 2 - 10,0.5,0.5,0);
}

if myImage != noone {
	draw_sprite_ext(myImage,0,bbox_left + ((bbox_right - bbox_left) / 2), bbox_top + ((bbox_bottom - bbox_top) / 2), 1, 1, 0, myColor, 1);
}