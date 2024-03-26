/// @description Insert description here
// You can write your code in this editor
// Inherit the parent event
x -= global.globalSpeed;

if bbox_right < -20 {
	instance_destroy();	
}

switch currentState {
	
	case enemyState.walking:
	
	x -= 8;
	
	if particle_create_timer > 0 {
	particle_create_timer--;		
	} else {
		
		var myParticle = instance_create_depth(x,y,depth + 1, General_particle_eft);
		myParticle.disperseDirectional(2,.95,180 + irandom_range(-10,10),.9,30);
		
	particle_create_timer = 1;
	}
	
	break;
	
	case enemyState.attacking:
	
	break;
	
	case enemyState.death:

	currentState = enemyState.walking;
	
	break;
	
}