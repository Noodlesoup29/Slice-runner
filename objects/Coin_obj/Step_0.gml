/// @description Insert description here
// You can write your code in this editor


speed -= 0.1;

if speed < 0 {
	if instance_exists(oPlayer) {
		direction =	point_direction(x,y,oPlayer.x,oPlayer.y) + 180;
	}
}
