Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PlayWeaponDown'
function PlayWeaponDown()
{
	local byte wstyle;

	wstyle = GetWeaponSwitchStyle();
	// End:0x25
	if(__NFUN_119__(MyWeapAttach, none))
	{
		wpattach = MyWeapAttach;		
	}
	else
	{
		// End:0x49
		if(__NFUN_119__(Weapon, none))
		{
			wpattach = WeaponAttachment(Weapon.ThirdPersonActor);
		}
	}
	AnimEndSwitch();
	// End:0x86
	if(__NFUN_155__(int(wstyle), int(0)))
	{
		AnimBlendParams(13, 1.0000000, 0.1000000, 0.0000000, 'MALE01 spine1');
		WeaponBlendTime = 0.1000000;
	}
	switch(wstyle)
	{
		// End:0xF5
		case 0:
			// End:0xF2
			if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'URETHRA1')))
			{
				AnimBlendParams(13, 1.0000000, 0.1000000, 0.0000000, 'MALE01 spine1');
				WeaponBlendTime = 0.1000000;
				__NFUN_259__('s_piss_end', 1.5000000, 0.1000000, 13);
			}
			// End:0x312
			break;
		// End:0xFA
		case 8:
		// End:0x136
		case 1:
			// End:0x11F
			if(bIsCrouched)
			{
				__NFUN_259__('c_draw_sh_out', 1.5000000, 0.1000000, 13);				
			}
			else
			{
				__NFUN_259__('s_holster_sh', 1.5000000, 0.1000000, 13);
			}
			// End:0x312
			break;
		// End:0x172
		case 2:
			// End:0x15B
			if(bIsCrouched)
			{
				__NFUN_259__('cb2_holster', 1.5000000, 0.1000000, 13);				
			}
			else
			{
				__NFUN_259__('sb2_holster', 1.5000000, 0.1000000, 13);
			}
			// End:0x312
			break;
		// End:0x1AE
		case 3:
			// End:0x197
			if(bIsCrouched)
			{
				__NFUN_259__('cb3_holster', 1.5000000, 0.1000000, 13);				
			}
			else
			{
				__NFUN_259__('sb3_holster', 1.5000000, 0.1000000, 13);
			}
			// End:0x312
			break;
		// End:0x1EA
		case 4:
			// End:0x1D3
			if(bIsCrouched)
			{
				__NFUN_259__('c_draw_dh', 1.5000000, 0.1000000, 13);				
			}
			else
			{
				__NFUN_259__('s_holster_dh', 1.5000000, 0.1000000, 13);
			}
			// End:0x312
			break;
		// End:0x226
		case 5:
			// End:0x20F
			if(bIsCrouched)
			{
				__NFUN_259__('c_draw_dh', 1.5000000, 0.1000000, 13);				
			}
			else
			{
				__NFUN_259__('s_holster_dh', 1.5000000, 0.1000000, 13);
			}
			// End:0x312
			break;
		// End:0x242
		case 6:
			__NFUN_259__('s_draw_sh_out', 1.5000000, 0.1000000, 13);
			// End:0x312
			break;
		// End:0x25E
		case 7:
			__NFUN_259__('sc_holster', 1.5000000, 0.1000000, 13);
			// End:0x312
			break;
		// End:0x2F0
		case 9:
			// End:0x2B9
			if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_132__(__NFUN_254__(wpattach.FiringMode, 'SHOVEL1'), __NFUN_254__(wpattach.FiringMode, 'WEED1'))))
			{
				__NFUN_259__('s_holster_shovel', 1.5000000, 0.1000000, 13);				
			}
			else
			{
				// End:0x2D9
				if(bIsCrouched)
				{
					__NFUN_259__('c_draw_sh_out', 1.5000000, 0.1000000, 13);					
				}
				else
				{
					__NFUN_259__('s_draw_sh_out', 1.5000000, 0.1000000, 13);
				}
			}
			// End:0x312
			break;
		// End:0xFFFF
		default:
			__NFUN_232__("Unknown EWeaponHoldStyle");
			// End:0x312
			break;
			break;
	}
	return;
}
