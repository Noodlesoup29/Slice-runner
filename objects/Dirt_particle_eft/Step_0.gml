/// @description Insert description here
// You can write your code in this editor

x -= global.globalSpeed;
x += hSpeed;
y += vSpeed

image_alpha *= .95;

vSpeed += 0.5;
hSpeed *= .85;

if image_alpha <= 0 {
	instance_destroy();
}






















