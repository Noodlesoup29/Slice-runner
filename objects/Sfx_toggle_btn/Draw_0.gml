/// @description Insert description here
// You can write your code in this editor


draw_self();

textCenter();

draw_text(x,bbox_top - 10, "Sound effects")

if global.sfxOn {
	draw_text(x,y, "On");	
} else {
	draw_text(x,y, "Off");	
}