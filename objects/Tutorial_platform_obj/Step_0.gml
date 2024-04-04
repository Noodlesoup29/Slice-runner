/// @description Insert description here
// You can write your code in this editor

x -= global.globalSpeed;

if bbox_right < -20 {
	instance_destroy();	
}

	if spawnEnemy {
		
		switch spawnEnemyChosen {
			
			default:
				
			break;
			
			case Saw_obj:
				var myEnemy = instance_create_depth(irandom_range(bbox_left + 25, bbox_right - 25),bbox_top,depth + 1, spawnEnemyChosen);
			break;
			
			case Normal_enemy_obj:
				var myEnemy = instance_create_depth(bbox_right - 25,bbox_top,depth - 1, spawnEnemyChosen);
				myEnemy.follow = self;
			break;
			
		}

		spawnEnemy = false;
	}