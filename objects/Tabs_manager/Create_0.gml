/// @description Insert description here
// You can write your code in this editor

var sideLengths = 11;

startingPoint = bbox_left + sideLengths;
width = (bbox_right - bbox_left) - (sideLengths * 2);
height = (bbox_bottom - bbox_top) - (sideLengths * 2);

cellWidth = width / 3;
cellHeight = height;

currentTab = "skins";
page = 1;
pageCount = 0;
createCells = true;

cell1 = noone;
cell2 = noone;
cell3 = noone;

function switchTab(tabName) {
	currentTab = tabName;
	page = 1;
	createCells = true;
}

function nextPage() {
	if page < pageCount {
		page++;
		createCells = true;
	}
}

function prevPage() {
	if page > 1 {
		page--;
		createCells = true;
	}
}

function createNewSells(pageNum) {
		if createCells {
			
			if instance_exists(Shop_cell) {
				cell1 = noone;
				cell2 = noone;
				cell3 = noone;
				instance_destroy(Shop_cell);	
				instance_destroy(Purchase_btn);
			}
			
			pageCount = pageNum;
			
			var cellSpriteWidth_ = sprite_get_width(Slice_type_3);
			var cellSpriteHeight_ = sprite_get_height(Slice_type_3);
			var yLoc_ = bbox_top + 11;
			var purchaseYOffset = 15;
			
			cell1 = instance_create_depth(startingPoint, yLoc_, depth - 1, Shop_cell,
				{
				image_xscale : cellWidth / cellSpriteWidth_,
				image_yscale : cellHeight / cellSpriteHeight_,
				}
			);
			cell1.myPurchaseBtn = instance_create_depth(cell1.bbox_left + ((cell1.bbox_right - cell1.bbox_left) / 2),cell1.bbox_bottom - purchaseYOffset, cell1.depth - 1,Purchase_btn)
			
			cell2 = instance_create_depth(startingPoint + cellWidth, yLoc_, depth - 1, Shop_cell,
				{
				image_xscale : cellWidth / cellSpriteWidth_,
				image_yscale : cellHeight / cellSpriteHeight_,
				}
			);
			cell2.myPurchaseBtn = instance_create_depth(cell2.bbox_left + ((cell2.bbox_right - cell2.bbox_left) / 2),cell2.bbox_bottom - purchaseYOffset, cell2.depth - 1,Purchase_btn)
			
			cell3 = instance_create_depth(startingPoint + cellWidth * 2, yLoc_, depth - 1, Shop_cell,
				{
				image_xscale : cellWidth / cellSpriteWidth_,
				image_yscale : cellHeight / cellSpriteHeight_,
				}
			);
			cell3.myPurchaseBtn = instance_create_depth(cell3.bbox_left + ((cell3.bbox_right - cell3.bbox_left) / 2),cell3.bbox_bottom - purchaseYOffset, cell3.depth - 1,Purchase_btn)
			
			createCells = false;
		}
}

function giveCellStats(theCell, theTitle, theImage, theCost, theType, dictName) {
	theCell.myTitle = theTitle;
	theCell.myImage = theImage;
	theCell.myCost = theCost;
	theCell.myType = theType;
	theCell.dictionaryName = dictName;
}

function giveCellStatsColor(theCell, theTitle, theImage, theCost, theType, dictName, theColor) {
	theCell.myTitle = theTitle;
	theCell.myImage = theImage;
	theCell.myCost = theCost;
	theCell.myType = theType;
	theCell.dictionaryName = dictName;
	theCell.myColor = theColor
}