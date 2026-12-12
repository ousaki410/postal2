Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetAnimStanding'
simulated function SetAnimStanding()
{
	local byte hold;

	// End:0x2B
	if(__NFUN_130__(__NFUN_119__(PlayerController(Controller), none), PlayerController(Controller).bIsTyping))
	{
		return;
	}
	hold = GetWeaponHoldStyle();
	// End:0x50
	if(__NFUN_119__(MyWeapAttach, none))
	{
		wpattach = MyWeapAttach;		
	}
	else
	{
		// End:0x74
		if(__NFUN_119__(Weapon, none))
		{
			wpattach = WeaponAttachment(Weapon.ThirdPersonActor);
		}
	}
	// End:0x2F0
	if(__NFUN_130__(__NFUN_155__(int(hold), int(0)), __NFUN_154__(int(mood), int(2))))
	{
		switch(GetWeaponHoldStyle())
		{
			// End:0xD4
			case 1:
				// End:0xC1
				if(__NFUN_129__(bLeftFoot))
				{
					LoopIfNeeded('ss_base_singleframe', 1.0000000);					
				}
				else
				{
					LoopIfNeeded('ss_base_singleframe2', 1.0000000);
				}
				// End:0x2ED
				break;
			// End:0xEC
			case 2:
				LoopIfNeeded('sb2_base_singleframe', 1.0000000);
				// End:0x2ED
				break;
			// End:0x104
			case 3:
				LoopIfNeeded('sb3_base_singleframe', 1.0000000);
				// End:0x2ED
				break;
			// End:0x138
			case 4:
				// End:0x125
				if(bIsTrained)
				{
					LoopIfNeeded('sd1_base2', 1.0000000);					
				}
				else
				{
					LoopIfNeeded('sd2_base', 1.0000000);
				}
				// End:0x2ED
				break;
			// End:0x16C
			case 5:
				// End:0x159
				if(bIsTrained)
				{
					LoopIfNeeded('sd1_base', 1.0000000);					
				}
				else
				{
					LoopIfNeeded('sd2_base', 1.0000000);
				}
				// End:0x2ED
				break;
			// End:0x184
			case 6:
				LoopIfNeeded('sd_base_gas', 1.0000000);
				// End:0x2ED
				break;
			// End:0x19C
			case 7:
				LoopIfNeeded('sc_base', 1.0000000);
				// End:0x2ED
				break;
			// End:0x1B4
			case 8:
				LoopIfNeeded('sg_base', 1.0000000);
				// End:0x2ED
				break;
			// End:0x2C6
			case 9:
				// End:0x20B
				if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_132__(__NFUN_254__(wpattach.FiringMode, 'SHOVEL1'), __NFUN_254__(wpattach.FiringMode, 'WEED1'))))
				{
					LoopIfNeeded('sd_base', 1.0000000);					
				}
				else
				{
					// End:0x243
					if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'CLIPPER1')))
					{
						LoopIfNeeded('shears_idle', 1.0000000);						
					}
					else
					{
						// End:0x27B
						if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'BASEBALLBAT1')))
						{
							LoopIfNeeded('BatIdle', 1.0000000);							
						}
						else
						{
							// End:0x2B3
							if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'KATANA1')))
							{
								LoopIfNeeded('KatanaIdle', 1.0000000);								
							}
							else
							{
								LoopIfNeeded('s_base1', 1.0000000);
							}
						}
					}
				}
				// End:0x2ED
				break;
			// End:0x2CB
			case 0:
			// End:0xFFFF
			default:
				__NFUN_232__("Unknown EWeaponHoldStyle");
				// End:0x2ED
				break;
				break;
		}		
	}
	else
	{
		LoopIfNeeded(GetAnimStand(), __NFUN_174__(1.0000000, __NFUN_172__(__NFUN_195__(), float(10))));
	}
	return;
}
