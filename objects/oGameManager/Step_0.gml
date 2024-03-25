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
		myScoreTimer = 5;
		}
		
		if platform_spawn_Timer > 0 {
		platform_spawn_Timer--;	
		} else {
		
		var myPlat = instance_create_layer(room_width + 20, y,"Objects_below", Platform_obj);
		
		platform_spawn_Timer = 120;
		}
		
		if spawnSpikeTimer > 0 {
		spawnSpikeTimer--;	
		} else {
		
		var mySpike = instance_create_layer(600,Floor_obj.bbox_top,"Objects_below", Spikes_obj);
		
		spawnSpikeTimer = irandom_range(60,180);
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
			currentState = enemyState.walking;	
			image_xscale = 1;
		}
	
	break;

}






















