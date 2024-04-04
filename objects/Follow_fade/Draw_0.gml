/// @description Insert description here
// You can write your code in this editor


gpu_set_fog(true, c_white, 0, 1000)
if instance_exists(follow) {
	draw_sprite_ext(follow.sprite_index, follow.image_index,follow.x,follow.y,follow.image_xscale,follow.image_yscale,0,c_white,image_alpha);
}
gpu_set_fog(false, c_white,0,1000)













