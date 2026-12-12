Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PlayWeaponSwitch'
function PlayWeaponSwitch()
{
	local @NULL newWeapon;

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
	// End:0xB0
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(newWeapon.AmmoType, none), newWeapon.AmmoType.HasAmmo()), __NFUN_119__(newWeapon.ThirdPersonActor, none)))
	{
		newWeapon.ThirdPersonActor.bHidden = false;
	}
	// End:0xE7
	if(__NFUN_155__(int(wstyle), int(0)))
	{
		AnimBlendParams(13, 1.0000000, 0.0000000, 0.0000000, 'MALE01 spine1');
		WeaponBlendTime = 0.1000000;
	}
	switch(wstyle)
	{
		// End:0x156
		case 0:
			// End:0x153
			if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'URETHRA1')))
			{
				AnimBlendParams(13, 1.0000000, 0.0000000, 0.0000000, 'MALE01 spine1');
				WeaponBlendTime = 0.1000000;
				__NFUN_259__('s_piss_start', 2.0000000, 0.0000000, 13);
			}
			// End:0x373
			break;
		// End:0x15B
		case 8:
		// End:0x197
		case 1:
			// End:0x180
			if(bIsCrouched)
			{
				__NFUN_259__('c_draw_sh_in', 2.0000000, 0.0000000, 13);				
			}
			else
			{
				__NFUN_259__('s_load_sh', 2.0000000, 0.0000000, 13);
			}
			// End:0x373
			break;
		// End:0x1D3
		case 2:
			// End:0x1BC
			if(bIsCrouched)
			{
				__NFUN_259__('cb2_unholster', 2.0000000, 0.0000000, 13);				
			}
			else
			{
				__NFUN_259__('sb2_unholster', 2.0000000, 0.0000000, 13);
			}
			// End:0x373
			break;
		// End:0x20F
		case 3:
			// End:0x1F8
			if(bIsCrouched)
			{
				__NFUN_259__('cb3_unholster', 2.0000000, 0.0000000, 13);				
			}
			else
			{
				__NFUN_259__('sb3_unholster', 2.0000000, 0.0000000, 13);
			}
			// End:0x373
			break;
		// End:0x24B
		case 4:
			// End:0x234
			if(bIsCrouched)
			{
				__NFUN_259__('c_draw_dh', 2.0000000, 0.0000000, 13);				
			}
			else
			{
				__NFUN_259__('s_load_dh', 2.0000000, 0.0000000, 13);
			}
			// End:0x373
			break;
		// End:0x287
		case 5:
			// End:0x270
			if(bIsCrouched)
			{
				__NFUN_259__('c_draw_dh', 2.0000000, 0.0000000, 13);				
			}
			else
			{
				__NFUN_259__('s_load_dh', 2.0000000, 0.0000000, 13);
			}
			// End:0x373
			break;
		// End:0x2A3
		case 6:
			__NFUN_259__('s_draw_sh_in', 2.0000000, 0.0000000, 13);
			// End:0x373
			break;
		// End:0x2BF
		case 7:
			__NFUN_259__('sc_load', 2.0000000, 0.0000000, 13);
			// End:0x373
			break;
		// End:0x351
		case 9:
			// End:0x31A
			if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_132__(__NFUN_254__(wpattach.FiringMode, 'SHOVEL1'), __NFUN_254__(wpattach.FiringMode, 'WEED1'))))
			{
				__NFUN_259__('s_load_shovel', 1.5000000, 0.1000000, 13);				
			}
			else
			{
				// End:0x33A
				if(bIsCrouched)
				{
					__NFUN_259__('c_draw_sh_in', 2.0000000, 0.0000000, 13);					
				}
				else
				{
					__NFUN_259__('s_draw_sh_in', 2.0000000, 0.0000000, 13);
				}
			}
			// End:0x373
			break;
		// End:0xFFFF
		default:
			__NFUN_232__("Unknown EWeaponHoldStyle");
			// End:0x373
			break;
			break;
	}
	return;
}
