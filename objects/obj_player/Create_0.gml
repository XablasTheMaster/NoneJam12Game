velh=0;
velv=0;
vel=5;
grv = .4;

jmp_force = -7;

#region keys
left=false;
right=false;
up=false
down=false;
jmp=false;
#endregion

estado = noone;
chao=noone;

get_input = function()
{
	left = keyboard_check(vk_left);
	right = keyboard_check(vk_right);
	jmp = keyboard_check_pressed(vk_space);
}

checa_chao = function()
{
	chao = place_meeting(x,y+1,obj_ground);
}

apply_move = function()
{
	velh = (right - left) * vel;

}

apply_grav = function()
{
	velv += grv;	
}


estado_idle = function()
{
	apply_grav()
	if (left xor right or up xor down)
	{
		estado = estado_move;
	}
	
	if (jmp)
	{
		velv = jmp_force
		estado = estado_jump;	
	}
}	

estado_move = function()
{
	apply_move();
	
	if (jmp)
	{
		velv = jmp_force
		estado = estado_jump;	
	}
}

estado_jump = function()
{
	apply_move();
	apply_grav();
	//if (velv > 0) caindo
	//if (velv < 0) subindo
	
	if(chao)
	{
		estado = estado_idle;	
	}
}	

estado=estado_idle;