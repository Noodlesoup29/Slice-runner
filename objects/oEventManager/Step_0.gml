/// @description Insert description here
// You can write your code in this editor

if global.eventActive {

	switch (currentState) {
		
		case eventState.initiate:
		
			switch (chosenEvent) {
				
				case "spikes":
				
					if spikesBeginTimer > 0 {
						
						if dirtShakeTimer > 0 {
							dirtShakeTimer--;	
						} else {
							
							for(var i = 0; i < 20; i++) {
								var myDirt = instance_create_layer(random_range(0,room_width),Floor_obj.bbox_top, "Objects_below", Dirt_particle_eft);
							}
							
							dirtShakeTimer = 5;
						}
						
						spikesBeginTimer--;	
					} else {
						
						var mySpike = instance_create_layer(0,Floor_obj.bbox_bottom,"Under_floor", Event_spikes_obj);
						
						currentState = eventState.active;
					}
				
				break;
				
			}
		
		break;
		
		case eventState.active:
		
			switch (chosenEvent) {
				
				case "spikes":
				
					if spikesEventLength > 0 {
						spikesEventLength--;	
					} else {
						currentState = eventState.over;
					}
				
				break;
				
			}
		
		break;
		
		case eventState.over:
		
			switch (chosenEvent) {
				
				case "spikes":
				
					resetEventState();
				
				break;
				
			}
		
		break;
		
	}

}






















