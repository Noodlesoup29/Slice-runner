/// @description Insert description here
// You can write your code in this editor
depth = Background_obj.depth - 1;
var moveSpeed = (global.globalSpeed / 3) * global.speedMultiplier;

x -= moveSpeed;

if x - moveSpeed <= -512 {
x = ogX;
}


