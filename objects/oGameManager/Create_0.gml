/// @description Insert description here
// You can write your code in this editor

beginAlpha = 1;
global.UIAlpha = 0;
dashUIAmt = 0;
dashUIColor = #64D88C;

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

currentGameState = gameState.Menu;

global.speedMultiplier = 1;
global.globalSpeed = 2;
global.platformSwitch = choose(-1,1);

myScore = 0;
myScoreTimer = 0;
platform_spawn_Timer = 0;

spawnSpikeTimer = 0;


global.dashTimerMax = 360;









