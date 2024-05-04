/// @description Insert description here
// You can write your code in this editor

x -= global.globalSpeed;

if bbox_right < -20 or (!instance_exists(follow) and follow != noone){
	instance_destroy();	
	exit;
}

if x < room_width {
	if spawnSound {
		audio_play_sound(Enemy_appear,1,false);
		spawnSound = false;
	}
}

switch currentState {
	
	case enemyState.walking:
	
	break;
	
	case enemyState.attacking:
	
	break;
	
	case enemyState.death:
	
		instance_create_depth(x,y - (bbox_bottom - bbox_top) / 2,depth,Slash_eft);
		
		for (var i = 0; i < 10; i++) {
			var myPart_ = instance_create_depth(x,y - (bbox_bottom - bbox_top) / 2,depth,Slash_particle_eft);
			myPart_.direction = (i * 36) + (random_range(-10,10));
		}
		
		dropCoin();
		
		instance_destroy();
	
	break;
	
}