repeat(abs(velh))
{
	if (!place_meeting(x+sign(velh), y, obj_ground))
	{
		x += sign(velh);
	}else{
		velh=0;
		break;
	}
}		

repeat(abs(velv))
{
	if (!place_meeting(x, y+sign(velv), obj_ground))
	{
		y += sign(velv);
	}else{
		velv=0;
		break;
	}
}	

if(velh != 0) image_xscale = sign(velh);