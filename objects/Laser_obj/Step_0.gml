/// @description Insert description here
// You can write your code in this editor
// Inherit the parent event
event_inherited();

switch currentState {

	case 0: //Idle
	
		sprite_index = Laser_spr;
	
		if attackTimer > 0 {
			attackTimer--;	
		} else {
			
			sprite_index = Laser_idle_spr;
			mySound = audio_play_sound(Laser_charge_snd,1,false);
			
			currentState = 1;
			attackTimer = irandom_range(60,120);
		}
	
	break;
	
	case 1: //Attack
		
		if instance_exists(oPlayer) {
			var maxDist_ = 200;
			var dist_ = point_distance(x,y,oPlayer.x,y);
			audio_sound_gain(mySound, 1 - ((clamp(dist_,0,200) / maxDist_)), 0);
		}
	
		if sprite_index == Laser_idle_spr {
			if image_index >= image_number - 1 {
				var myLaser = instance_create_depth(x - global.globalSpeed / 2,bbox_top + 7,depth+1, Laser_beam_obj);
				myLaser.follow = id;	
				sprite_index = Laser_shoot_spr;
			}
		}
		
		if sprite_index == Laser_shoot_spr {
			
		}
	
	break;
	
	case 2:
	
	break;

}