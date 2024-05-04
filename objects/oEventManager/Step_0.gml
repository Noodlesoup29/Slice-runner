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
							
							if !audio_is_playing(Spike_event_snd) {
								audio_play_sound(Spike_event_snd,1,false);	
							}
							
							oCamera.beginShake(true,5);
							
							dirtShakeTimer = 5;
						}
						
						spikesBeginTimer--;	
					} else {
						
						var mySpike = instance_create_layer(0,Floor_obj.bbox_bottom,"Under_floor", Event_spikes_obj);
						
						currentState = eventState.active;
					}
				
				break;
				
				case "fly-enemy-swarm":
				
					if beginFly == false {
						
						if !instance_exists(Fly_enemy_swarm_obj) {
							var myInst = instance_create_layer(room_width - (sprite_get_width(Fly_warning_spr) / 2), flyRandomLocation, "Objects_below", Fly_enemy_swarm_obj);
							myInst.follow = id;
						}
						
					} else {
						currentState = eventState.active;	
					}
				
				break;
				
				case "fly-enemy-drop":
				
					global.UIAlpha = lerp(global.UIAlpha,0.7,0.1);
					
					if initiateTimer < 120 {
						
						if dropSpawnTimer > 0 {
						dropSpawnTimer--;
						} else {
							var randNum = irandom_range(1,5);
							for (var i = 0; i < randNum; i++) {
								var myInst_ = instance_create_layer((room_width/2) + irandom_range(-(room_width/3),room_width/3), room_width/4 + irandom_range(-10,10),"Objects_below", Dropping_enemy_warning)
							}
						dropSpawnTimer = irandom_range(1,3);
						}
						
						initiateTimer++;
					} else {
						if !instance_exists(Dropping_enemy_warning) {
							beginDrop = true;	
						}
					}
					
					if beginDrop == true {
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
				
				case "fly-enemy-swarm":
				
					if !audio_is_playing(Fly_event_snd) {
						audio_play_sound(Fly_event_snd,1,false);	
					}
				
					flyTimer--;
					
					if flyTimer > 0 {
						
						if flyEnemySpawnTimer > 0 {
						flyEnemySpawnTimer--;	
						} else {
						instance_create_layer(room_width + 50, flyRandomLocation + random_range(-15,10), "Objects_below", Flying_enemy_obj);
						flyEnemySpawnTimer = irandom_range(0,3);
						}
						
					} else {
						audio_stop_sound(Fly_event_snd);
						currentState = eventState.over;			
					}
				
				break;
				
				case "fly-enemy-drop":
				
					dropEventTimer--;
					
					if dropEventTimer > 0 {
						
						if dropSpawnTimer > 0 {
						dropSpawnTimer--;	
						} else {
						instance_create_layer(irandom_range(20,room_width-20), -30, "Objects_below", Dropping_enemy_event);
						dropSpawnTimer = irandom_range(30,60);
						}
						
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
				
				case "fly-enemy-swarm":
				
					resetEventState();
				
				break;
				
				case "fly-enemy-drop":
				
					resetEventState();
					
				break;
				
			}
		
		break;
		
	}

}






















