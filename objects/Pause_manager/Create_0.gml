/// @description Insert description here
// You can write your code in this editor

audio_play_sound(Open_menu_snd,1,false);

lowerSoundExt(0.2);

image_yscale = 0;
image_xscale = (512/48) / 2;

myBlack = instance_create_depth(x,y,depth + 1, Pause_black);
myContinue = instance_create_depth(x,y,depth - 1, Pause_play_again_btn);
myQuit = instance_create_depth(x,y + 55,depth - 1, Pause_quit_btn);
textAlpha = 0;

timer = 60;
secondCounter = 3;

delete_ = false;
























