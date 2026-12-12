Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetAnimWalking'
simulated function SetAnimWalking()
{
	local byte hold;

	WalkingPct = GetDefaultWalkingPct();
	MovementPct = GetDefaultMovementPct();
	// End:0x48
	if(__NFUN_132__(__NFUN_154__(int(mood), int(2)), __NFUN_154__(int(mood), int(1))))
	{
		RotationRate = CombatRotationRate;		
	}
	else
	{
		RotationRate = default.RotationRate;
	}
	hold = GetWeaponHoldStyle();
	// End:0x78
	if(__NFUN_119__(MyWeapAttach, none))
	{
		wpattach = MyWeapAttach;		
	}
	else
	{
		// End:0x9C
		if(__NFUN_119__(Weapon, none))
		{
			wpattach = WeaponAttachment(Weapon.ThirdPersonActor);
		}
	}
	// End:0x71C
	if(__NFUN_130__(__NFUN_155__(int(hold), int(0)), __NFUN_154__(int(mood), int(2))))
	{
		switch(GetWeaponHoldStyle())
		{
			// End:0x142
			case 1:
				TurnLeftAnim = 'ss_base_singleframe';
				TurnRightAnim = 'ss_base_singleframe';
				MovementAnims[0] = 'ss_walk';
				// End:0x10B
				if(__NFUN_129__(AllowBackpeddle()))
				{
					MovementAnims[1] = MovementAnims[0];					
				}
				else
				{
					MovementAnims[1] = 'ss_walkback';
				}
				MovementAnims[2] = 'ss_strafel';
				MovementAnims[3] = 'ss_strafer';
				WalkingPct = SingleGunWalkPct;
				// End:0x719
				break;
			// End:0x1BE
			case 2:
				TurnLeftAnim = 'sb2_base_singleframe';
				TurnRightAnim = 'sb2_base_singleframe';
				MovementAnims[0] = 'sb2_walk';
				// End:0x187
				if(__NFUN_129__(AllowBackpeddle()))
				{
					MovementAnims[1] = MovementAnims[0];					
				}
				else
				{
					MovementAnims[1] = 'sb2_walk';
				}
				MovementAnims[2] = 'sb2_strafel';
				MovementAnims[3] = 'sb2_strafer';
				WalkingPct = SingleGunWalkPct;
				// End:0x719
				break;
			// End:0x23A
			case 3:
				TurnLeftAnim = 'sb3_base_singleframe';
				TurnRightAnim = 'sb3_base_singleframe';
				MovementAnims[0] = 'sb3_walk';
				// End:0x203
				if(__NFUN_129__(AllowBackpeddle()))
				{
					MovementAnims[1] = MovementAnims[0];					
				}
				else
				{
					MovementAnims[1] = 'sb3_walk';
				}
				MovementAnims[2] = 'sb3_strafel';
				MovementAnims[3] = 'sb3_strafer';
				WalkingPct = SingleGunWalkPct;
				// End:0x719
				break;
			// End:0x2EE
			case 4:
				// End:0x261
				if(bIsTrained)
				{
					useanim1 = 'sd1_base2';
					useanim2 = 'sd1_walk';					
				}
				else
				{
					useanim1 = 'sd2_base';
					useanim2 = 'sd2_walk';
				}
				TurnLeftAnim = useanim1;
				TurnRightAnim = useanim1;
				MovementAnims[0] = useanim2;
				// End:0x2B7
				if(__NFUN_129__(AllowBackpeddle()))
				{
					MovementAnims[1] = MovementAnims[0];					
				}
				else
				{
					MovementAnims[1] = 'sd1_walkback';
				}
				MovementAnims[2] = 'sd2_strafel';
				MovementAnims[3] = 'sd2_strafer';
				WalkingPct = DoubleGunWalkPct;
				// End:0x719
				break;
			// End:0x3A2
			case 5:
				// End:0x315
				if(bIsTrained)
				{
					useanim1 = 'sd1_base';
					useanim2 = 'sd1_walk';					
				}
				else
				{
					useanim1 = 'sd2_base';
					useanim2 = 'sd2_walk';
				}
				TurnLeftAnim = useanim1;
				TurnRightAnim = useanim1;
				MovementAnims[0] = useanim2;
				// End:0x36B
				if(__NFUN_129__(AllowBackpeddle()))
				{
					MovementAnims[1] = MovementAnims[0];					
				}
				else
				{
					MovementAnims[1] = 'sd1_walkback';
				}
				MovementAnims[2] = 'sd2_strafel';
				MovementAnims[3] = 'sd2_strafer';
				WalkingPct = DoubleGunWalkPct;
				// End:0x719
				break;
			// End:0x401
			case 6:
				TurnLeftAnim = 'sd_base_gas';
				TurnRightAnim = 'sd_base_gas';
				MovementAnims[0] = 'sd_walk_gas';
				MovementAnims[1] = 'sd_walk_gas';
				MovementAnims[2] = 's_strafel';
				MovementAnims[3] = 's_strafer';
				WalkingPct = SingleGunWalkPct;
				// End:0x719
				break;
			// End:0x460
			case 7:
				TurnLeftAnim = 'sc_base';
				TurnRightAnim = 'sc_base';
				MovementAnims[0] = 'sc_walk';
				MovementAnims[1] = 'sc_walk';
				MovementAnims[2] = 'sc_walk';
				MovementAnims[3] = 'sc_walk';
				WalkingPct = SingleGunWalkPct;
				// End:0x719
				break;
			// End:0x4B4
			case 8:
				TurnLeftAnim = 'sg_base';
				TurnRightAnim = 'sg_base';
				MovementAnims[0] = 'sg_walk';
				MovementAnims[1] = 'sg_walk';
				MovementAnims[2] = 's_strafel';
				MovementAnims[3] = 's_strafer';
				// End:0x719
				break;
			// End:0x6F2
			case 9:
				// End:0x547
				if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_132__(__NFUN_254__(wpattach.FiringMode, 'SHOVEL1'), __NFUN_254__(wpattach.FiringMode, 'WEED1'))))
				{
					TurnLeftAnim = 'sd_base';
					TurnRightAnim = 'sd_base';
					MovementAnims[0] = 'sd_walk';
					MovementAnims[1] = 'sd_walk';
					MovementAnims[2] = 's_strafel';
					MovementAnims[3] = 's_strafer';					
				}
				else
				{
					// End:0x5BB
					if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'CLIPPER1')))
					{
						TurnLeftAnim = 'shears_idle';
						TurnRightAnim = 'shears_idle';
						MovementAnims[0] = 'HTWALK';
						MovementAnims[1] = 'HTWALK';
						MovementAnims[2] = 's_strafel';
						MovementAnims[3] = 's_strafer';						
					}
					else
					{
						// End:0x62F
						if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'BASEBALLBAT1')))
						{
							TurnLeftAnim = 'BatIdle';
							TurnRightAnim = 'BatIdle';
							MovementAnims[0] = 'sd_walk';
							MovementAnims[1] = 'sd_walk';
							MovementAnims[2] = 's_strafel';
							MovementAnims[3] = 's_strafer';							
						}
						else
						{
							// End:0x6A3
							if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'KATANA1')))
							{
								TurnLeftAnim = 'KatanaIdle';
								TurnRightAnim = 'KatanaIdle';
								MovementAnims[0] = 's_walk1';
								MovementAnims[1] = 's_walk1';
								MovementAnims[2] = 's_strafel';
								MovementAnims[3] = 's_strafer';								
							}
							else
							{
								TurnLeftAnim = 's_base1';
								TurnRightAnim = 's_base1';
								MovementAnims[0] = 's_walk1';
								MovementAnims[1] = 's_walk1';
								MovementAnims[2] = 's_strafel';
								MovementAnims[3] = 's_strafer';
							}
						}
					}
				}
				// End:0x719
				break;
			// End:0x6F7
			case 0:
			// End:0xFFFF
			default:
				__NFUN_232__("Unknown EWeaponHoldStyle");
				// End:0x719
				break;
				break;
		}		
	}
	else
	{
		// End:0x860
		if(__NFUN_130__(bIsFeminine, __NFUN_154__(int(mood), int(0))))
		{
			// End:0x7EA
			if(bIsGhetto)
			{
				TurnLeftAnim = 's_turn1';
				TurnRightAnim = 's_turn1';
				switch(AnimGroupUsed)
				{
					// End:0x79B
					case 0:
						MovementAnims[0] = 'sf_walk1';
						// End:0x78B
						if(__NFUN_129__(AllowBackpeddle()))
						{
							MovementAnims[1] = MovementAnims[0];							
						}
						else
						{
							MovementAnims[1] = 's_walkback';
						}
						// End:0x7DC
						break;
					// End:0x7D9
					case 1:
						MovementAnims[0] = 'sf_walk3';
						// End:0x7C9
						if(__NFUN_129__(AllowBackpeddle()))
						{
							MovementAnims[1] = MovementAnims[0];							
						}
						else
						{
							MovementAnims[1] = 's_walkback';
						}
						// End:0x7DC
						break;
					// End:0xFFFF
					default:
						break;
				}
				WalkingPct = GhettoFemWalkPct;				
			}
			else
			{
				TurnLeftAnim = 's_turn1';
				TurnRightAnim = 's_turn1';
				// End:0x81B
				if(__NFUN_154__(AnimGroupUsed, 0))
				{
					MovementAnims[0] = 'sf_walk2';					
				}
				else
				{
					MovementAnims[0] = 'pl_s_catwalk';
				}
				// End:0x845
				if(__NFUN_129__(AllowBackpeddle()))
				{
					MovementAnims[1] = MovementAnims[0];					
				}
				else
				{
					MovementAnims[1] = 's_walkback';
				}
				WalkingPct = FemWalkPct;
			}			
		}
		else
		{
			// End:0x8D6
			if(__NFUN_130__(bIsGhetto, __NFUN_154__(int(mood), int(0))))
			{
				TurnLeftAnim = 's_turn1';
				TurnRightAnim = 's_turn1';
				MovementAnims[0] = 's_walk3';
				// End:0x8BB
				if(__NFUN_129__(AllowBackpeddle()))
				{
					MovementAnims[1] = MovementAnims[0];					
				}
				else
				{
					MovementAnims[1] = 's_walkback';
				}
				WalkingPct = GhettoWalkPct;				
			}
			else
			{
				TurnLeftAnim = 's_turn1';
				TurnRightAnim = 's_turn1';
				// End:0x922
				if(__NFUN_130__(__NFUN_130__(bIsTrained, __NFUN_154__(int(hold), int(4))), __NFUN_263__('sd4_walk')))
				{
					useanim1 = 'sd4_walk';					
				}
				else
				{
					switch(AnimGroupUsed)
					{
						// End:0x946
						case 0:
							useanim1 = 's_walk1';
							useanim1 = 's_walk1';
							// End:0x966
							break;
						// End:0x963
						case 1:
							useanim1 = 's_walk4';
							useanim1 = 's_walk4';
							// End:0x966
							break;
						// End:0xFFFF
						default:
							break;
					}
				}
				MovementAnims[0] = useanim1;
				// End:0x990
				if(__NFUN_129__(AllowBackpeddle()))
				{
					MovementAnims[1] = MovementAnims[0];					
				}
				else
				{
					MovementAnims[1] = 's_walkback';
				}
			}
		}
		// End:0x9DE
		if(__NFUN_132__(__NFUN_154__(int(mood), int(2)), __NFUN_154__(int(mood), int(1))))
		{
			MovementAnims[2] = 's_strafel';
			MovementAnims[3] = 's_strafer';			
		}
		else
		{
			MovementAnims[2] = MovementAnims[0];
			MovementAnims[3] = MovementAnims[0];
		}
	}
	// End:0xA3D
	if(bNoExtendedAnims)
	{
		MovementAnims[0] = 'holding_walk';
		MovementAnims[1] = 'holding_walk';
		MovementAnims[2] = 'holding_walk';
		MovementAnims[3] = 'holding_walk';
	}
	// End:0xA82
	if(__NFUN_255__(SpecialHoldWalkAnim, 'None'))
	{
		MovementAnims[0] = SpecialHoldWalkAnim;
		MovementAnims[1] = SpecialHoldWalkAnim;
		MovementAnims[2] = SpecialHoldWalkAnim;
		MovementAnims[3] = SpecialHoldWalkAnim;
	}
	return;
}
