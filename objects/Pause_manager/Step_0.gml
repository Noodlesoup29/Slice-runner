/// @description Insert description here
// You can write your code in this editor

if delete_ == false {
	
	image_yscale = lerp(image_yscale, 4, 0.1);
	
	if image_yscale + 0.5 > 4 {
		textAlpha = lerp(textAlpha,1, 0.1);	
	}
	
} else {
	
	if textAlpha - 0.05 < 0 {
		
		textAlpha = 0;
		
		image_yscale = lerp(0, image_yscale, 0.8);
		myBlack.delete_ = true;
	
		if image_yscale - 0.025 <= 0 {
		
			if timer > 0 {
			timer--	
			} else {
			secondCounter--;
			timer = 60;
			}
		
			if secondCounter == 0 {
			
				instance_destroy(Paused_obj);
				instance_activate_all();
		
				with (Enemy_parent) {
					x -= global.globalSpeed;
				}
				with (Obstacles_parent) {
					x -= global.globalSpeed;
				}
				with (Parent_eft) {
					x -= global.globalSpeed;
				}
		
				oManager.allObjs = noone;
				ds_list_clear(oManager.list_of_objs);
				global.pause = false;
				instance_destroy();	
			}
			instance_destroy(myContinue);	
			instance_destroy(myQuit);
		}
	} else {
		textAlpha = lerp(0,textAlpha,0.8);
	}
	
}
























