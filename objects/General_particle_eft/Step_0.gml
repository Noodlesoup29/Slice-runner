
x -= global.globalSpeed;

if timer > 0 {
	timer--;	
} else {

image_alpha *= mult;

if image_alpha <= 0 {
	instance_destroy();	
}

}

speed *= spdMult;





