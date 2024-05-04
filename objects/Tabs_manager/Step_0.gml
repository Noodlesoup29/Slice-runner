/// @description Insert description here
// You can write your code in this editor

switch (currentTab) {

	case "skins":
	
		createNewSells(1);
		
		switch (page) {
			
			case 1:
				
				var cell1_ = "Character_1";
				var cell2_ = "Character_2";
				var cell3_ = "Character_3";
				
				giveCellStats(cell1,"Skin 1", Character_4_shop_spr, 100, "One-time", cell1_);
				giveCellStats(cell2,"Skin 2", Character_2_shop_spr, 100, "One-time", cell2_);
				giveCellStats(cell3,"Skin 3", Character_3_shop_spr, 100, "One-time", cell3_);
				
				with (cell1) {
					isPurchased(cell1_);
				}
				with (cell2) {
					isPurchased(cell2_);
				}
				with (cell3) {
					isPurchased(cell3_);
				}
				
			break;
			
		}
	
	break;
	
	case "coins":
	
		createNewSells(1);
		
		switch (page) {
			
			case 1:
				giveCellStats(cell1,"10 coins", noone, 100, "Keep-buying", "");
				giveCellStats(cell2,"100 coins", noone, 100, "Keep-buying", "");
				giveCellStats(cell3,"200 coins", noone, 100, "Keep-buying", "");
			break;
			
		}
		
		with (cell1) {
			if myType == "Keep-buying" {
				myPurchaseFunc = function() {
					purchased = false;
				}
			}
		}
		with (cell2) {
			if myType == "Keep-buying" {
				myPurchaseFunc = function() {
					purchased = false;
				}
			}
		}
		with (cell3) {
			if myType == "Keep-buying" {
				myPurchaseFunc = function() {
					purchased = false;
				}
			}
		}
	
	break;
	
	case "dashes":
	
	createNewSells(4);
	
	switch (page) {
			
		case 1:
			
			var cell1_ = "Dash_blue";
			var cell2_ = "Dash_cyan";
			var cell3_ = "Dash_red";
		
			giveCellStatsColor(cell1,"Dash blue", Dash_shop_spr, 25, "One-time", cell1_, #1D3EB1);
			giveCellStatsColor(cell2,"Dash cyan", Dash_shop_spr, 25, "One-time", cell2_, #2FACDA);
			giveCellStatsColor(cell3,"Dash red", Dash_shop_spr, 25, "One-time", cell3_, #9C1B4D);
				
			with (cell1) {
				isPurchased(cell1_);
			}
			with (cell2) {
				isPurchased(cell2_);
			}
			with (cell3) {
				isPurchased(cell3_);	
			}
				
		break;
		
		case 2:
			
			var cell1_ = "Dash_light_red";
			var cell2_ = "Dash_green";
			var cell3_ = "Dash_light_green";
		
			giveCellStatsColor(cell1,"Dash light red", Dash_shop_spr, 25, "One-time", cell1_, #EF6262);
			giveCellStatsColor(cell2,"Dash green", Dash_shop_spr, 25, "One-time", cell2_, #076029);
			giveCellStatsColor(cell3,"Dash light green", Dash_shop_spr, 25, "One-time", cell3_, #A4CC42);
				
			with (cell1) {
				isPurchased(cell1_);
			}
			with (cell2) {
				isPurchased(cell2_);
			}
			with (cell3) {
				isPurchased(cell3_);	
			}
				
		break;
		
		case 3:
			
			var cell1_ = "Dash_yellow";
			var cell2_ = "Dash_light_yellow";
			var cell3_ = "Dash_brown";
		
			giveCellStatsColor(cell1,"Dash yellow", Dash_shop_spr, 25, "One-time", cell1_, #E0C423);
			giveCellStatsColor(cell2,"Dash light yellow", Dash_shop_spr, 25, "One-time", cell2_, #F7EC8A);
			giveCellStatsColor(cell3,"Dash brown", Dash_shop_spr, 25, "One-time", cell3_, #752C3E);
				
			with (cell1) {
				isPurchased(cell1_);
			}
			with (cell2) {
				isPurchased(cell2_);
			}
			with (cell3) {
				isPurchased(cell3_);	
			}
				
		break;
		
		case 4:
			
			var cell1_ = "Dash_light_brown";
			var cell2_ = "Dash_pink";
			var cell3_ = "Dash_light_pink";
		
			giveCellStatsColor(cell1,"Dash light brown", Dash_shop_spr, 25, "One-time", cell1_, #A14744);
			giveCellStatsColor(cell2,"Dash pink", Dash_shop_spr, 25, "One-time", cell2_, #BA3FAF);
			giveCellStatsColor(cell3,"Dash light pink", Dash_shop_spr, 25, "One-time", cell3_, #F89CC0);
				
			with (cell1) {
				isPurchased(cell1_);
			}
			with (cell2) {
				isPurchased(cell2_);
			}
			with (cell3) {
				isPurchased(cell3_);	
			}
				
		break;
			
	}
	
	break;
	
	case "effects":
	
		createNewSells(2);
	
		switch (page) {
			
			case 1:
			
				var cell1_ = "Star_effect";
				var cell2_ = "Moon_effect";
				var cell3_ = "Triangle_effect";
		
				giveCellStats(cell1,"Star effect", Star_eft_spr, 25, "One-time", cell1_);
				giveCellStats(cell2,"Moon Effect", Moon_eft_spr, 25, "One-time", cell2_);
				giveCellStats(cell3,"Triange effect", Triangle_eft_spr, 25, "One-time", cell3_);
				
				with (cell1) {
					isPurchased(cell1_);
				}
				with (cell2) {
					isPurchased(cell2_);
				}
				with (cell3) {
					isPurchased(cell3_);	
				}
				
			break;
			
			case 2:
			
				var cell1_ = "Line_effect";
				var cell2_ = "Diamond_effect";
				var cell3_ = "Sprial_effect";
		
				giveCellStats(cell1,"Line effect", Line_eft_spr, 25, "One-time", cell1_);
				giveCellStats(cell2,"Diamond effect", Diamond_eft_spr, 25, "One-time", cell2_);
				giveCellStats(cell3,"Spiral effect", Spiral_eft_spr, 25, "One-time", cell3_);
				
				with (cell1) {
					isPurchased(cell1_);
				}
				with (cell2) {
					isPurchased(cell2_);
				}
				with (cell3) {
					isPurchased(cell3_);	
				}
				
			break;
			
		}
	
	break;

}




