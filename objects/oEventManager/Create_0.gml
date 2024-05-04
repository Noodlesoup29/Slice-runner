/// @description Insert description here
// You can write your code in this editor

allEvents = ds_list_create();
chosenEvent = "";
currentState = eventState.initiate;

function addAllEvents() {
	
	var canCreate = ds_list_size(global.trapEnemyList);
	
	if canCreate == 0 {
		
		//Short events
		ds_list_add(allEvents,"spikes");
		ds_list_add(allEvents,"fly-enemy-swarm");
		
		//Long events
		ds_list_add(allEvents,"fly-enemy-drop");
	}
	
}

function resetEventState() {
	global.eventActive = false;
	global.eventRange = global.eventRangeMax;
	global.spawnEnemies = true;
	global.spawnTraps = true;
	global.spawnFlyChase = true;
	global.spawnFlyTop = true;
	global.spawnFast = false;
}

function beginEvent() {
	
	global.eventActive = true;
	currentState = eventState.initiate;
	
	if ds_list_empty(allEvents) {
		addAllEvents();
	}
	
	var chosenValue_ = irandom_range(0,ds_list_size(allEvents) - 1);
	chosenEvent = ds_list_find_value(allEvents,chosenValue_);
	ds_list_delete(allEvents, chosenValue_);
	
	switch (chosenEvent) {
		
		default:
			global.eventActive = false;
			global.eventRange = global.eventRangeMax;
		break;
		
		case "spikes":
		
			var myInst_ = instance_create_depth(oPlayer.x,oPlayer.y,oPlayer.depth, Alert_obj);
			myInst_.follow = oPlayer;
		
			global.spawnEnemies = true;
			global.spawnTraps = false;
			
			spikesBeginTimer = 180;
			dirtShakeTimer = 5;
			spikesEventLength = round(irandom_range(360, 720));
		
		break;
		
		case "fly-enemy-swarm":
		
			var myInst_ = instance_create_depth(oPlayer.x,oPlayer.y,oPlayer.depth, Alert_obj);
			myInst_.follow = oPlayer;
			
			global.spawnEnemies = true;
			global.spawnTraps = true;
			global.spawnFlyChase = false;
			
			beginFly = false;
			flyTimer = irandom_range(360,720);
			flyEnemySpawnTimer = 0;
			flyRandomLocation = choose(72, 231)
			
		break;
		
		case "fly-enemy-drop":
		
			var myInst_ = instance_create_depth(oPlayer.x,oPlayer.y,oPlayer.depth, Alert_obj);
			myInst_.follow = oPlayer;
			
			global.spawnEnemies = false;
			global.spawnTraps = true;
			global.spawnFlyChase = false;
			global.spawnFlyTop = false;
			global.spawnFast = true;
			
			beginDrop = false;
			initiateTimer = 0;
			dropSpawnTimer = 0;
			dropEventTimer = irandom_range(480,790);
			
		break;
		
	}
	
}






















