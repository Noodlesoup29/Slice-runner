/// @description Insert description here
// You can write your code in this editor
// Inherit the parent event
event_inherited();

switch currentState {
	
	case enemyState.walking:
		
		if onFloor {
			x -= hSpeed;
		} else {

			var barLimit = follow.bbox_left + 50;

			x -= hSpeed;

			if x < barLimit {
				hSpeed = lerp(0,hSpeed, .95);
			} else {
				hSpeed = 0.5;
			}

		}
	
	break;
	
	case enemyState.attacking:
	
	break;
	
	case enemyState.death:
	
	
	break;
	
}
