/// @description Insert description here
// You can write your code in this editor

instance_create_depth(x,y,depth,oEventManager);

beginAlpha = 1;
global.UIAlpha = 0;
dashUIAmt = 0;
dashUIColor = #64D88C;

global.dashTimerMax = 360;
global.eventRangeMax = 5;

enum gameState {
	Menu,
	Initialize,
	Play,
	Lose
}

enum playerState {
	walking,
	dashing,
	death
}

enum enemyState {
	walking,
	attacking,
	death
}

enum eventState {
	initiate,
	active,
	over
}

currentGameState = gameState.Menu;

global.speedMultiplier = 1;
global.globalSpeed = 2;
global.platformSwitch = choose(-1,1);
global.eventRange = global.eventRangeMax;

global.eventActive = false;
global.spawnEnemies = true;
global.spawnTraps = true;

myScore = 0;
myScoreTimer = 0;
scoreWatcher = 0;

platform_spawn_Timer = 0;
spawnSpikeTimer = irandom_range(60,180);
flyEnemyTimer = irandom_range(480,640);
spawnDropTimer = irandom_range(480,640);

loseValueChange = true;







