/// @description Insert description here
// You can write your code in this editor

image_xscale = random_range(3,9);

var loc1_ = 197;
var loc2_ = 120;

yPlace = ds_list_create();
ds_list_add(yPlace, loc1_);
ds_list_add(yPlace, loc2_);

var lengthOfList = ds_list_size(yPlace) - 1;
if global.platformSwitch == 1 {
	y = ds_list_find_value(yPlace, lengthOfList);
} else if global.platformSwitch == -1 {
	y = ds_list_find_value(yPlace, lengthOfList - 1);
}
global.platformSwitch = -global.platformSwitch;

while (place_meeting(x,y,Platform_obj)) {
	
	lengthOfList--;
	y = ds_list_find_value(yPlace, lengthOfList);
	
	if lengthOfList <= 0 {
		instance_destroy();
		exit;
	}
	
}

if global.spawnFast {
	spawnItem = irandom_range(1,2);
} else {
	spawnItem = irandom_range(1,10);
}

if spawnItem == 1{
	
	myItemList = ds_list_create();
	ds_list_copy(myItemList,global.itemList);
	
	var chosenAsset = ds_list_find_value(myItemList, (irandom(ds_list_size(myItemList) - 1)));
	
	instance_create_layer(random_range(bbox_left + 25, bbox_right - 25), bbox_top - 4, "Objects_below", chosenAsset);
	
}

kindOfPlatform = ds_list_create();
ds_list_copy(kindOfPlatform, global.enemyList);

if oGameManager.myScore < 500 {
combination = choose(true, false);
} else {
combination = true;	
}

if combination {
	atkAmt = irandom_range(2,global.enemyCombAmt);	
} else {
	atkAmt = 1;	
}

for (var i = 0; i < atkAmt; i++) {
	
var chosenAttack = ds_list_find_value(kindOfPlatform, irandom_range(0,ds_list_size(kindOfPlatform) - 1));

switch chosenAttack {
	
	case "saw":
		if global.spawnTraps {
			var length_ = sprite_get_width(sprite_index) * image_xscale;

			if image_xscale <= 5 {
				var subDiv_ = irandom_range(1,2);
			} else {
				var subDiv_ = irandom_range(2,3);	
			}

			var cellWidth = length_/subDiv_;
			var cellPadding = cellWidth * 0.2;

			for (var i = 0; i < subDiv_; i++) {
				var start_ = i * cellWidth;

				instance_create_layer(bbox_left + irandom_range(start_ + cellPadding, (start_ + cellWidth) - cellPadding), y - 10, "Objects_below", Saw_obj);
			}
		}
	break;
	
	case "spikes":
		if global.spawnTraps {
			var length_ = sprite_get_width(sprite_index) * image_xscale;

			if image_xscale <= 5 {
				var subDiv_ = irandom_range(1,2);
			} else {
				var subDiv_ = irandom_range(2,3);	
			}

			var cellWidth = length_/subDiv_;
			var cellPadding = cellWidth * 0.2;

			for (var i = 0; i < subDiv_; i++) {
				var start_ = i * cellWidth;

				var mySpike = instance_create_layer(bbox_left + irandom_range(start_ + cellPadding, (start_ + cellWidth) - cellPadding), bbox_bottom, "Objects_below", Platform_spikes_obj);
				mySpike.image_yscale = -1;
			}
		}
	break;
	
	case "normal":
		if global.spawnEnemies {
			var onFloor = choose(false,true);
		
			if onFloor == false {
				var myInst = instance_create_layer(bbox_right - 10, bbox_top,"Objects_below" ,Normal_enemy_obj);
			} else {
				var myInst = instance_create_layer(bbox_right - 10, Floor_obj.bbox_top,"Objects_below", Normal_enemy_obj);
			}
		
			ds_list_delete(kindOfPlatform,ds_list_find_index(kindOfPlatform,chosenAttack));
		
			myInst.follow = id;
			myInst.onFloor = onFloor;	
		}
	break;
	
	case "ranged":
		if global.spawnEnemies {
			var onFloor = choose(false,true);
		
			if onFloor == false {
				var myInst = instance_create_layer(irandom_range(bbox_left + 10,bbox_right - 10), bbox_top,"Objects_below" ,Ranged_enemy_obj);
			} else {
				var myInst = instance_create_layer(irandom_range(bbox_left + 10,bbox_right - 10), Floor_obj.bbox_top,"Objects_below", Ranged_enemy_obj);
			}
		
			ds_list_delete(kindOfPlatform,ds_list_find_index(kindOfPlatform,chosenAttack));
		
			myInst.follow = id;
			myInst.onFloor = onFloor;	
		}
	break;
	
	case "frog":
		if global.spawnEnemies {
			var myInst = instance_create_layer(irandom_range(bbox_left + 10,bbox_right - 10), bbox_top,"Objects_below" ,Meele_range_enemy_obj);
			ds_list_delete(kindOfPlatform,ds_list_find_index(kindOfPlatform,chosenAttack));
		
			myInst.follow = id;
		}
	break;
	
}

ds_list_delete(kindOfPlatform, ds_list_find_index(kindOfPlatform,chosenAttack));

}

//debug = chosenAttack




