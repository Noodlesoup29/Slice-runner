/// @description Insert description here
// You can write your code in this editor

switch currentGameState {

	case gameState.Menu:
		
		lowerSound();
	
		if mouse_check_button_pressed(mb_any) {
			currentGameState = gameState.Initialize;
		}
		
		global.globalSpeed = 0.5;
	break;
	
	case gameState.Initialize:
	
		raiseSound();
	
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
		
		if global.eventActive == false {
			global.UIAlpha = lerp(global.UIAlpha,1,0.1);
		}
	
		myScoreTimer--;
		
		if myScoreTimer < 0 {
		myScore++;
		scoreWatcher++;
		enemyAddTimer++;
		trapEnemyAddTimer++;
		coinGiveTimer++;
		myScoreTimer = 5;
		}
		
		if myScore >= 300 {
			if coinGiveTimer >= 100 {
				with (oPlayer) {
					dropCoin();	
				}
				coinGiveTimer = 0;
			}
		}
		
		if global.eventActive {
			scoreWatcher = 0;	
		}
		
		if scoreWatcher + 1 == 100 {
		
		var randomNum = irandom_range(0,global.eventRange);
		
		if randomNum == global.eventRange {
			oEventManager.beginEvent();
			global.eventRange = global.eventRangeMax;
		} else {
			global.eventRange--;
		}
		
		scoreWatcher = 0;	
		}
		
		#region Enemy states manager
			
			if enemyAddTimer > enemyAddTimerMax {
				
				if !ds_list_empty(global.totalEnemyList) {
					var randChoiceInt = irandom(ds_list_size(global.totalEnemyList) - 1);
					var randomChoiceValue = ds_list_find_value(global.totalEnemyList, randChoiceInt);
				
					ds_list_add(global.enemyList, randomChoiceValue);
					ds_list_delete(global.totalEnemyList,randChoiceInt);
				}
				
				enemyAddTimerMax = irandom_range(120,180);
				enemyAddTimer = 0;
			}
			
			if trapEnemyAddTimer > trapEnemyAddTimerMax {
				
				if !ds_list_empty(global.trapEnemyList) {
					var randChoiceInt = irandom(ds_list_size(global.trapEnemyList) - 1);
					var randomChoiceValue = ds_list_find_value(global.trapEnemyList, randChoiceInt);

					switch (randomChoiceValue) {
					
						case "flyTop":
							global.spawnFlyTop = true;
						break;
						
						case "flySide":
							global.spawnFlyChase = true;
						break;
					
					}

					ds_list_delete(global.trapEnemyList,randChoiceInt);
				}
			
				trapEnemyAddTimerMax = irandom_range(120,180);
				trapEnemyAddTimer = 0;
			}
			
		#endregion
		
		#region States manager
			
			if myScore < 500 {
				global.eventRangeMax = 3;
			} else if myScore >= 500 and myScore < 1000{
					global.eventRangeMax = 2;
					global.enemyCombAmt = 3;
			} else if myScore >= 1000 and myScore < 2000 {
				global.eventRangeMax = 1;
			} else if myScore >= 2000 {
				
				if global.globalSpeed < 3 {
					global.globalSpeed += 0.001	
				} else {
					global.globalSpeed = 3;	
				}
				
			}
			
		#endregion
		
		#region //SPAWNING OBJECTS REGION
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
			
			if spawnLaserTimer > 0 {
			spawnLaserTimer--;	
			} else {
		
				var myLaser = instance_create_layer(600,Floor_obj.bbox_top,"Objects_top", Laser_obj);
		
			spawnLaserTimer = irandom_range(180,360);
			}
			
		}
		
		if global.spawnEnemies and global.spawnFlyChase{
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
		
		if global.spawnEnemies and global.spawnFlyTop{
			if spawnDropTimer > 0 {
			spawnDropTimer--;	
			} else {
			
				instance_create_layer(room_width / 2,-64,"Objects_below", Dropping_enemy_obj);
			
				spawnDropTimer = irandom_range(480,640);
			}
		}

		#endregion
	
	break;
	
	case gameState.Lose:
	
		lowerSoundExt(0.2);
	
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
			if (object_index != Meele_range_enemy_obj) and (object_index != Dropping_enemy_obj) and (object_index != Dropping_enemy_event){
			currentState = enemyState.walking;	
			image_xscale = 1;
			}
		}
	
	break;

}






















