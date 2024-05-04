/// @description Insert description here
// You can write your code in this editor

if keyboard_check(vk_escape) {
	escTimer++;	
} else {
	if escTimer > 0 {
		escTimer--;	
	}
}

if escTimer > 120 {
	transitionStart(Play_game,Fade_in,Fade_out);
}

switch tutorialState {

	case 0:
		
		if global.midTransition == false {
			basicText("Hello there! (Tap to continue)");
		}
		
	break;
	
	case 1:
	
		basicText("Welcome to the game! Ill show you how to play.");
	
	break;
	
	case 2:
	
		basicText("But first, let me spawn you in!");
	
	break;
	
	case 3:
	
		instance_destroy(Skip_tutorial);
		
		if !instance_exists(oPlayerTutorial) {
			var spawnX = -22;
			var spawnY = 240;
			instance_create_layer(spawnX,spawnY,"Objects", oPlayerTutorial);	
		} else {
			oPlayerTutorial.x = lerp(oPlayerTutorial.x,80,0.03);
		}
		
		global.globalSpeed = lerp(global.globalSpeed,2,0.02);
		
		if global.globalSpeed + 0.2 >= 2 and oPlayerTutorial.x + 10 >= 80 {
			oPlayerTutorial.canMove = true;
			nextPart();
		}
		
	break;
	
	case 4:
		
		oPlayerTutorial.dashCoolDown = 0;
		basicTextTimed("Great! You are in the game.", 180);
	
	break;
	
	case 5:
		oPlayerTutorial.dashCoolDown = 0;
		basicTextTimed("To move, WASD. You know, basic stuff", 180);
	
	break;
	
	case 6:
	
		global.UIAlpha = lerp(global.UIAlpha,1,0.1);
	
			if charCount <= string_length(text){
			
				text = "Alright, now for the cool stuff! Wait for the bar to charge and press space to dash!";
			
				charCount += 1; 	
			}
			
			if oPlayerTutorial.currentState == playerState.dashing {
				nextPartExt(120);
			}
	
	break;
	
	case 7:
		
		basicTextTimed("Nice! Awesome dashing!", 200);
		
	break;
	
	
	case 8:
		
		basicTextTimed("Lets try adding some obstacles now!", 480);
		
	break;
	
	case 9:

		spawnPlatforms(noone);
		
		if charCount <= string_length(text){
			
			text = "These are platforms. Use them to get around. Ill let you play around with them for a little bit. Press S to fall through them.";
			
			charCount += 1; 	
		}
		
		if platformSpawnCount > 5 {
			platformSpawnCount = 0;
			nextPartExt(120);
		}
	
	break;
	
	case 10:
	
		spawnPlatforms(Saw_obj);
		
		if charCount <= string_length(text){
			
			text = "Here are some traps! There are obviously more types of traps, but this should give you a good idea.";
			
			charCount += 1; 	
		}
		
		if platformSpawnCount > 5 {
			platformSpawnCount = 0;
			nextPartExt(360);
		}
		
	break;
	
	case 11:
	
		spawnPlatforms(Saw_obj);
		
		if !instance_exists(Traps_diagram) {
			var myInst_ = instance_create_layer(0,10,layer,Traps_diagram);	
			myInst_.follow = self;
		}
		
		if charCount <= string_length(text){
			
			text = "One important note, you only get damaged if you fall or jump directly towards a trap. Try it out!";
			
			charCount += 1; 	
			
		}
		
	break;
	
	case 12:
	
		basicTextTimed("Lets show you enemies now!", 120);
	
	break;
	
	case 13:
	
		spawnPlatforms(Normal_enemy_obj);

		if charCount <= string_length(text){
			
			text = "Here is an enemy. Try dashing towards it!";
			
			charCount += 1; 	
			
		}
	
	break;
	
	case 14:
	
		basicTextTimed("Nice job!", 120);
	
	break;
	
	case 15:
		
		basicTextTimed("One last thing...", 240);
		
	break;
	
	case 16:
	
		textWidth = 200;
		
		if !instance_exists(Dash_digram_obj) {
			oPlayerTutorial.dashCoolDown = 0;
			var myInst_ = instance_create_layer(0,10,layer,Dash_digram_obj);	
			myInst_.follow = self;
		}
	
		if charCount <= string_length(text){
			
			text = "You see that little portion of the bar thats lighter?";
			
			charCount += 1; 	
		}
	
	break;
	
	case 17:
	
		textWidth = 400;
	
		basicTextTimed("Basically, if you dash at an enemy when the bar is full, you will regain your dash back!", 240);
	
	break;
	
	case 18:
	
		basicTextTimed("Thats all I have for you. Enjoy the game!", 240);
	
	break;
	
	case 19:
	
		transitionStart(Play_game,Fade_in,Fade_out);
	
	break;

}