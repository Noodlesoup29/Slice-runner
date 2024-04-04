// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function Collisions(){
	
if (place_meeting(x + hSpeed, y, Solid_obj)) {
	while(!place_meeting(x + sign(hSpeed), y, Solid_obj)){
		x += sign(hSpeed);
	}
	hSpeed = 0;
}

if (place_meeting(x, y + vSpeed, Solid_obj)) {
	while(place_meeting(x, y + sign(vSpeed), Solid_obj) == false){
		y += sign(vSpeed);
	}
	vSpeed = 0;
} 

if x < room_width / 2 {
	var nearestWall = instance_nearest(x,y,Solid_obj);
	if (place_meeting(x,y,nearestWall)) {
		hSpeed = 1;	
	}
} 

var _movingPlat = instance_place(x,y + max(1,vSpeed), Platform_obj);
if (_movingPlat and bbox_bottom - 1 <= _movingPlat.bbox_top) {
if keyboard_check_pressed(ord("S")) {
	y += 2;
}
if !keyboard_check_pressed(ord("S")) {
	if vSpeed > 0 {
			while(!place_meeting(x, y + sign(vSpeed), Platform_obj)){
				y += sign(vSpeed);
				aerial = true;
			}
			vSpeed = 0;
			aerial = false;
	}
	
	var speed_ = global.globalSpeed / 2;
	
	if !(place_meeting(x - speed_ - hSpeed,y,Solid_obj)) {
		x -= speed_;
	}
	
}
}
var _movingPlat2 = instance_place(x,y + max(1,vSpeed), Floor_obj);
if (_movingPlat2 and bbox_bottom - 5 <= _movingPlat2.bbox_top) {

	if vSpeed > 0 {
			while(!place_meeting(x, y + sign(vSpeed), Floor_obj)){
				y += sign(vSpeed);
				aerial = true;
			}
			vSpeed = 0;
			aerial = false;
	}

}

}

function givePlayerDashBack() {
	
	if room == Play_game {
		if oPlayer.dashCoolDown >= oPlayer.dashUISections * 2 {
			oPlayer.dashCoolDown = global.dashTimerMax;
		}
	}
	
	if room == Tutorial_room {
		if oPlayerTutorial.dashCoolDown >= oPlayerTutorial.dashUISections * 2 {
			oPlayerTutorial.dashCoolDown = global.dashTimerMax;
		}
	}
	
}

function playerFlash() {
	
	var myFade = instance_create_depth(oPlayer.x,oPlayer.y,oPlayer.depth - 10, Follow_fade);
	myFade.setFadeTwo(oPlayer.sprite_index, 10, .8,1);
	myFade.follow = oPlayer;
	
}

function dropCoin() {

	var randomNumChance = irandom_range(0,0);
	
	if randomNumChance == 0 {
		instance_create_depth(x,y,depth - 1, Coin_obj);
	}

}

function textCenter() {
	draw_set_halign(fa_center);
	draw_set_valign(fa_center);	
}