/// @description Insert description here
// You can write your code in this editor

if global.musicOn {
	audio_group_load(MusicSoundGroup);
} else {
	audio_group_unload(MusicSoundGroup)
}

if global.sfxOn {
	audio_group_load(SoundEffects);
} else {
	audio_group_unload(SoundEffects)
}

switch global.playerEquiped {
	
	case "Robot":
		global.dashSprite = Robot_dash_spr;
		global.fallSprite =  Robot_fall_spr;
		global.jumpSprite = Robot_jump_spr;
		global.playerSprite = Robot_spr;
	break;
	
	case "Tv":
		global.dashSprite = Tv_dash_spr;
		global.fallSprite = Tv_fall_spr;
		global.jumpSprite = Tv_jump_spr;
		global.playerSprite = Tv_spr;	
	break;
	
	case "Human":
		global.dashSprite = Human_dash_spr;
		global.fallSprite =  Human_fall_spr;
		global.jumpSprite = Human_jump_spr;
		global.playerSprite = Human_spr;	
	break;
	
	case "Fox":
		global.dashSprite = Fox_dash_spr;
		global.fallSprite =  Fox_fall_spr;
		global.jumpSprite = Fox_jump_spr;
		global.playerSprite = Fox_spr;
	break;
	
}

#region Pause region
if room == Menu {
global.pause = false;	
}

if room == Play_game{
if global.pause {
	
	if createPause {
	
	instance_activate_object(oCamera);
	instance_activate_object(oCursor);

	myPause = instance_create_layer(room_width/2,room_height/2,"Managers",Pause_manager);
	createPause = false;
	}

} else {
	
	var canPause =
	oGameManager.currentGameState != gameState.Lose and
	oGameManager.currentGameState != gameState.Initialize and
	oGameManager.currentGameState != gameState.Menu and
	//oCamera.canTrack = true and
	global.midTransition == false;
	
	if (keyboard_check_pressed(vk_escape) or keyboard_check_pressed(ord("P"))) and canPause{
		
		with Pause_parent {
			ds_list_add(other.list_of_objs,id);	
		}
		
		for (var i = 0; i < ds_list_size(list_of_objs); i++) {
			var currentInst = ds_list_find_value(list_of_objs,i);
			if instance_exists(currentInst) {
				if currentInst.sprite_index != noone {
					allObjs[i,0] = currentInst.sprite_index;
				} else {
					allObjs[i,0] = White;
				}
				allObjs[i,1] = currentInst.image_index;
				allObjs[i,2] = currentInst.x;
				allObjs[i,3] = currentInst.y;
				allObjs[i,4] = currentInst.image_xscale;
				allObjs[i,5] = currentInst.image_yscale;
				allObjs[i,6] = currentInst.image_angle;
				allObjs[i,7] = currentInst.image_blend;
				allObjs[i,8] = currentInst.image_alpha;
				allObjs[i,9] = currentInst.depth;
			} else {
				allObjs[i,0] = White;
				allObjs[i,1] = 0;
				allObjs[i,2] = 0;
				allObjs[i,3] = 0;
				allObjs[i,4] = 0;
				allObjs[i,5] = 0;
				allObjs[i,6] = 0;
				allObjs[i,7] = c_black;
				allObjs[i,8] = 0;
				allObjs[i,9] = 0;
			}
		}

		instance_deactivate_all(true);
		
		for (var i = 0; i < ds_list_size(list_of_objs); i++) {
			var inst_ = instance_create_depth(0,0,0,Paused_obj);
			inst_.sprite_index = allObjs[i,0];
			inst_.image_index = allObjs[i,1];
			inst_.x = allObjs[i,2];
			inst_.y = allObjs[i,3];
			inst_.image_xscale = allObjs[i,4];
			inst_.image_yscale = allObjs[i,5];
			inst_.image_angle = allObjs[i,6];
			inst_.image_blend = allObjs[i,7];
			inst_.image_alpha = allObjs[i,8];
			inst_.depth = allObjs[i,9];
		}
		
		global.pause = true;
	}

	createPause = true;
	
}
}
#endregion

if room == Menu {
	
	if saveOnce {
		saveGame();
		saveOnce = false;
	}
	
	pauseSounds();
	playMySong(Menu_theme);
	
} else {
	saveOnce = true;	
}

if room == Play_game {
	
	pauseSounds();
	
	if instance_exists(oGameManager) {
		if oGameManager.currentGameState != gameState.Menu {
			playMySong(Game_theme);
		}
	}
	
} 

if room == Tutorial_room {
	
	pauseSounds();

}

if room == Shop_room or room == Wardrobe_room or room == Settings_room or room == Credits_room{
	
	pauseSounds();
	playMySong(Etc_room_theme);
		
}