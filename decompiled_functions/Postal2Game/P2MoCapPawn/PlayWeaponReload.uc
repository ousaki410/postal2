Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PlayWeaponReload'
function PlayWeaponReload()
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
	// End:0x86
	if(__NFUN_155__(int(wstyle), int(0)))
	{
		AnimBlendParams(13, 1.0000000, 0.0000000, 0.0000000, 'MALE01 spine1');
		WeaponBlendTime = 0.0000000;
	}
	switch(wstyle)
	{
		// End:0x92
		case 0:
		// End:0x97
		case 8:
		// End:0xD3
		case 1:
			// End:0xBC
			if(bIsCrouched)
			{
				__NFUN_259__('C_ReloadSingle', 0.8000000, 0.0000000, 13);				
			}
			else
			{
				__NFUN_259__('ReloadSingle', 0.8000000, 0.0000000, 13);
			}
			// End:0x278
			break;
		// End:0x10F
		case 4:
			// End:0xF8
			if(bIsCrouched)
			{
				__NFUN_259__('C_ReloadMP', 0.8000000, 0.0000000, 13);				
			}
			else
			{
				__NFUN_259__('ReloadMP', 0.8000000, 0.0000000, 13);
			}
			// End:0x278
			break;
		// End:0x1A7
		case 5:
			// End:0x170
			if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'SHORTY1')))
			{
				// End:0x159
				if(bIsCrouched)
				{
					__NFUN_259__('C_ReloadShorty', 0.8000000, 0.0000000, 13);					
				}
				else
				{
					__NFUN_259__('ReloadShorty', 0.8000000, 0.0000000, 13);
				}				
			}
			else
			{
				// End:0x190
				if(bIsCrouched)
				{
					__NFUN_259__('C_ReloadDouble', 0.8000000, 0.0000000, 13);					
				}
				else
				{
					__NFUN_259__('ReloadDouble', 0.8000000, 0.0000000, 13);
				}
			}
			// End:0x278
			break;
		// End:0x1AC
		case 6:
		// End:0x1B1
		case 7:
		// End:0x212
		case 9:
			// End:0x20F
			if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'BONG1')))
			{
				// End:0x1FB
				if(bIsCrouched)
				{
					__NFUN_259__('C_ReloadBong', 0.8000000, 0.0000000, 13);					
				}
				else
				{
					__NFUN_259__('ReloadBong', 0.8000000, 0.0000000, 13);
				}
			}
			// End:0x278
			break;
		// End:0x256
		case 2:
			// End:0x256
			if(__NFUN_119__(wpattach, none))
			{
				// End:0x242
				if(bIsCrouched)
				{
					__NFUN_259__('C_ReloadAkimbo', 0.8000000, 0.0000000, 13);					
				}
				else
				{
					__NFUN_259__('ReloadAkimbo', 0.8000000, 0.0000000, 13);
				}
			}
		// End:0xFFFF
		default:
			__NFUN_232__("Unknown EWeaponHoldStyle");
			// End:0x278
			break;
			break;
	}
	return;
}
