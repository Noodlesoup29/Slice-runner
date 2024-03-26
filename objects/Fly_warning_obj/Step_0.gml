/// @description Insert description here
// You can write your code in this editor

if delete_ == false {

	image_alpha = lerp(image_alpha,1,0.05);
	
	if image_alpha + 0.1 > 1 {
		timer--;
		
		if timer < 0 {
			delete_ = true;	
		}
	}

} else {
	
	image_alpha = lerp(0,image_alpha,0.05);
	
	if image_alpha - 0.1 < 0 {
		instance_create_layer(x + 100, y, "Objects_below", Flying_enemy_obj);
		instance_destroy(id);	
	}
	
}





