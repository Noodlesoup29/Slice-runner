/// @description Insert description here
// You can write your code in this editor

global.tutorial = false;

beginAlpha = 1;
global.UIAlpha = 0;
dashUIAmt = 0;
dashUIColor = #64D88C;

global.dashTimerMax = 1080;
global.eventRangeMax = 3;
global.platformSwitch = choose(-1,1);

platform_spawn_Timer = 0;
platformSpawnCount = 0;

tutorialState = 0;

charCount = 0;
text = "";
textPart = text;
timer = 180;

textWidth = 400;
theX = Skip_tutorial.x;
theY = Skip_tutorial.y;
escTimer = 0;

nextPart = function() {
	timer = 180;
	text = "";
	charCount = 0;
	tutorialState++;	
}

nextPartExt = function(timer_) {
	timer = timer_;
	text = "";
	charCount = 0;
	tutorialState++;	
}

basicText = function(myString_) {
	if charCount <= string_length(text){
			
			text = myString_;
			
			charCount += 1; 	
		} else {
			if mouse_check_button_pressed(mb_any) {
				nextPart();
			}
		}
}

basicTextTimed = function(myString_,timer_) {
	if charCount <= string_length(text){
			
		text = myString_;
			
		charCount += 1; 	
	}
	timer--;
		
	if timer < 0 {
		nextPartExt(timer_);	
	}
} 

spawnPlatforms = function(enemy_) {
	if platform_spawn_Timer > 0 {
		platform_spawn_Timer--;	
	} else {
		
		var myPlat = instance_create_layer(room_width + 20, y,"Objects_below", Tutorial_platform_obj);
		myPlat.spawnEnemyChosen = enemy_;
		platformSpawnCount++;
		platform_spawn_Timer = 120;
	}
}