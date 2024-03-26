/// @description Insert description here
// You can write your code in this editor

switch currentGameState {

	case gameState.Menu:
		if mouse_check_button_pressed(mb_any) {
			currentGameState = gameState.Initialize;
		}
		
		global.globalSpeed = 0.5;
	break;
	
	case gameState.Initialize:
	
		beginAlpha *= .90;
	
		if !instance_exists(oPlayer) {
			var spawnX = -22;
			var spawnY = 240;
			instance_create_layer(spawnX,spawnY,"Objects", oPlayer);	
		} else {
			oPlayer.x = lerp(oPlayer.x,80,0.03);
		}
		
		global.globalSpeed = lerp(global.globalSpeed,2,0.02);
		
		if global.globalSpeed + 0.2 >= 2 and oPlayer.x + 10 >= 80 {
			global.globalSpeed = 2;
			currentGameState = gameState.Play;	
		}
		
	break;
	
	case gameState.Play:
	
		global.UIAlpha = lerp(global.UIAlpha,1,0.1);
	
		myScoreTimer--;
		
		if myScoreTimer < 0 {
		myScore++;
		scoreWatcher++;
		myScoreTimer = 5;
		}
		
		if global.eventActive {
			scoreWatcher = 0;	
		}
		
		if scoreWatcher + 1 == 100 {
		
		var randomNum = irandom_range(0,global.eventRange);
		
		if randomNum == global.eventRange {
			oEventManager.beginEvent();
			global.eventRange = 5;
		} else {
			global.eventRange--;
		}
		
		scoreWatcher = 0;	
		}
		
		if platform_spawn_Timer > 0 {
		platform_spawn_Timer--;	
		} else {
		
			var myPlat = instance_create_layer(room_width + 20, y,"Objects_below", Platform_obj);
		
		platform_spawn_Timer = 120;
		}
		
		if global.spawnTraps {
			if spawnSpikeTimer > 0 {
			spawnSpikeTimer--;	
			} else {
		
				var mySpike = instance_create_layer(600,Floor_obj.bbox_top,"Objects_below", Spikes_obj);
		
			spawnSpikeTimer = irandom_range(60,180);
			}
		}
		
		if global.spawnEnemies {
			if flyEnemyTimer > 0 {
			flyEnemyTimer--;	
			} else {
			
				var loc1 = 72;
				var loc2 = 158;
				var loc3 = 231;
			
				var chosenLoc = choose(loc1, loc2, loc3);
			
				instance_create_layer(room_width - (sprite_get_width(Fly_warning_spr) / 2),chosenLoc,"Objects_top", Fly_warning_obj);
			
			flyEnemyTimer = irandom_range(480,640);
			}
		}
		
		if global.spawnEnemies {
			if spawnDropTimer > 0 {
			spawnDropTimer--;	
			} else {
			
				instance_create_layer(room_width / 2,-64,"Objects_below", Dropping_enemy_obj);
			
				spawnDropTimer = irandom_range(480,640);
			}
		}
	
	break;
	
	case gameState.Lose:
	
		if myScore > global.highScore {
			global.highScore = myScore;	
		}
	
		global.globalSpeed = lerp(0, global.globalSpeed, .98);
		
		if round(global.globalSpeed) == 0 {
			if !instance_exists(Lose_manager) {
				instance_create_layer(room_width/2,room_height/2,"Managers",Lose_manager);
			}
		}
		
		with (Enemy_parent) {
			if (object_index != Meele_range_enemy_obj) and (object_index != Dropping_enemy_obj){
			currentState = enemyState.walking;	
			image_xscale = 1;
			}
		}
	
	break;

}






















