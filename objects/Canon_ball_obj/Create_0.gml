/// @description Insert description here
// You can write your code in this editor

speed = 0;
direction = 0;
speedMax = random_range(2,3);
chose_dir = 0;
timer = 120;

particleTimer = 0;

alarm[0] = 180;

directionOneTime = true;

delete_ = false;

audio_play_sound(Ranged_shoot_snd,1,false);