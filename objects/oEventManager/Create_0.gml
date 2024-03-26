/// @description Insert description here
// You can write your code in this editor

allEvents = ds_list_create();
chosenEvent = "";
currentState = eventState.initiate;

function addAllEvents() {
	ds_list_add(allEvents,"spikes");
}

function resetEventState() {
	global.eventActive = false;
	global.eventRange = global.eventRangeMax;
	global.spawnEnemies = true;
	global.spawnTraps = true;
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
		
		case "spikes":
		
			global.spawnEnemies = true;
			global.spawnTraps = false;
			
			spikesBeginTimer = 180;
			dirtShakeTimer = 5;
			spikesEventLength = round(irandom_range(360, 720));
		
		break;
		
	}
	
}






















