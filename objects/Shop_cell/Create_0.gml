/// @description Insert description here
// You can write your code in this editor

myImage = noone;
myTitle = noone;
myCost = 0;
myPurchaseBtn = noone;
myColor = c_white;
purchased = false;

function isPurchased(item_name) {
	if (ds_map_find_value(global.Shop_purchases, item_name) == "Purchased") {
		ds_map_set(global.Shop_purchases, item_name, "Purchased");
		purchased = true;
	} else {
		ds_map_set(global.Shop_purchases, item_name, "Not_purchased");
		purchased = false;	
	}
}

myPurchaseFunc = function(mySelect_) {
	ds_map_set(global.Shop_purchases, mySelect_, "Purchased");
	purchased = true;
}

