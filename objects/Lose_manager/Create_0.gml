/// @description Insert description here
// You can write your code in this editor

audio_play_sound(Open_menu_snd,1,false);

image_xscale = 0;
image_yscale = 4;

instance_create_depth(x,y,depth + 1, Black_fade);

timer = 30;
secondTimer = 60;
coinAmt = oGameManager.coinsCollected;
subtractAmt = coinAmt / 30;
displayCoinAmt = global.coins;
stringFix = "";
textAlpha = 0;
createOnce = true;

currentNum = 0;
prevNum = 0;

global.coins += coinAmt;















