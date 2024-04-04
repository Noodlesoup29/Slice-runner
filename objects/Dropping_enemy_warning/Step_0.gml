/// @description Insert description here
// You can write your code in this editor
image_blend = c_black;
image_alpha = 0.8;
image_xscale = lerp(image_xscale, 0.5, 0.05);
image_yscale = image_xscale;

x += xRand;

y -= (1 + num);

num += 0.1

if y < -30 {
	instance_destroy();
}

