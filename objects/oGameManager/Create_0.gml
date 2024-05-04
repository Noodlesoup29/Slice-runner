/// @description Insert description here
// You can write your code in this editor
randomize();

instance_create_depth(x,y,depth,oEventManager);

beginAlpha = 1;
global.UIAlpha = 0;
dashUIAmt = 0;
dashUIColor = #64D88C;

global.dashTimerMax = 840;
global.eventRangeMax = 3;
global.enemyCombAmt = 2;

currentGameState = gameState.Menu;

global.speedMultiplier = 1;
global.globalSpeed = 2;
global.platformSwitch = choose(-1,1);
global.eventRange = global.eventRangeMax;
global.spawnFast = false;

coinsCollected = 0;

#region ds list enemt stuff

global.totalEnemyList = ds_list_create();
ds_list_add(global.totalEnemyList, "frog");
ds_list_add(global.totalEnemyList, "ranged");
ds_list_add(global.totalEnemyList, "normal");

global.enemyList = ds_list_create();
ds_list_add(global.enemyList, "nothing");
ds_list_add(global.enemyList, "saw");
ds_list_add(global.enemyList, "spikes");

global.trapEnemyList = ds_list_create();
ds_list_add(global.trapEnemyList, "flyTop");
ds_list_add(global.trapEnemyList, "flySide");

global.spawnFlyTop = false;
global.spawnFlyChase = false;
global.spawnLaser = true;
enemyAddTimer = 0;
enemyAddTimerMax = irandom_range(120,180);
trapEnemyAddTimer = 0;
trapEnemyAddTimerMax = irandom_range(120,180);
coinGiveTimer = 0;
changeTime = true;

#endregion

global.itemList = ds_list_create();
ds_list_add(global.itemList, Dash_reset_obj);
ds_list_add(global.itemList, Shield_up_obj);

global.eventActive = false;
global.spawnEnemies = true;
global.spawnTraps = true;

myScore = 0;
myScoreTimer = 0;
scoreWatcher = 0;

platform_spawn_Timer = 0;
spawnSpikeTimer = irandom_range(60,180);
flyEnemyTimer = 0; //irandom_range(480,640)
spawnDropTimer = 0; //irandom_range(480,640)
spawnLaserTimer = irandom_range(180,360);

loseValueChange = true;







