Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PlayFiring'
simulated function PlayFiring()
{
	local float Rate;

	StandingStill = __NFUN_130__(NoLegMotion(), __NFUN_132__(__NFUN_129__(bPlayer), __NFUN_130__(__NFUN_119__(Controller, none), __NFUN_142__(Controller.DesiredRotation, Controller.Rotation))));
	wstyle = GetWeaponFiringStyle();
	// End:0x86
	if(StandingStill)
	{
		AnimBlendParams(13, 1.0000000, 0.0000000, 0.0000000, 'MALE01 spine1');
		WeaponBlendTime = 0.0500000;
	}
	switch(wstyle)
	{
		// End:0xCF
		case 0:
			// End:0xB8
			if(__NFUN_254__(FiringMode, 'URETHRA1'))
			{
				__NFUN_259__('s_piss_loop', Rate, 0.0500000, 13);				
			}
			else
			{
				__NFUN_259__('s_gesture1', Rate, 0.0500000, 13);
			}
			// End:0x738
			break;
		// End:0x164
		case 1:
			// End:0x121
			if(__NFUN_254__(FiringMode, 'SHOCKER1'))
			{
				AnimBlendParams(13, 1.0000000, 0.0000000, 0.0000000, 'MALE01 spine1');
				WeaponBlendTime = 0.0500000;
				__NFUN_259__('sg_rocket', Rate, 0.0500000, 13);				
			}
			else
			{
				// End:0x161
				if(StandingStill)
				{
					// End:0x14D
					if(__NFUN_176__(__NFUN_195__(), 0.5000000))
					{
						__NFUN_259__('ss_recoil_singleframe1', Rate, 0.0500000, 13);						
					}
					else
					{
						__NFUN_259__('ss_recoil_singleframe2', Rate, 0.0500000, 13);
					}
				}
			}
			// End:0x738
			break;
		// End:0x1EF
		case 2:
			// End:0x1EC
			if(StandingStill)
			{
				// End:0x1B5
				if(bIsCrouched)
				{
					// End:0x19E
					if(__NFUN_176__(__NFUN_195__(), 0.5000000))
					{
						__NFUN_259__('cb2_recoil_singleframe1', Rate, 0.0500000, 13);						
					}
					else
					{
						__NFUN_259__('cb2_recoil_singleframe2', Rate, 0.0500000, 13);
					}					
				}
				else
				{
					// End:0x1D8
					if(__NFUN_176__(__NFUN_195__(), 0.5000000))
					{
						__NFUN_259__('sb2_recoil_singleframe1', Rate, 0.0500000, 13);						
					}
					else
					{
						__NFUN_259__('sb2_recoil_singleframe2', Rate, 0.0500000, 13);
					}
				}
			}
			// End:0x738
			break;
		// End:0x27A
		case 3:
			// End:0x277
			if(StandingStill)
			{
				// End:0x240
				if(bIsCrouched)
				{
					// End:0x229
					if(__NFUN_176__(__NFUN_195__(), 0.5000000))
					{
						__NFUN_259__('cb3_recoil_singleframe1', Rate, 0.0500000, 13);						
					}
					else
					{
						__NFUN_259__('cb3_recoil_singleframe2', Rate, 0.0500000, 13);
					}					
				}
				else
				{
					// End:0x263
					if(__NFUN_176__(__NFUN_195__(), 0.5000000))
					{
						__NFUN_259__('sb3_recoil_singleframe1', Rate, 0.0500000, 13);						
					}
					else
					{
						__NFUN_259__('sb3_recoil_singleframe2', Rate, 0.0500000, 13);
					}
				}
			}
			// End:0x738
			break;
		// End:0x345
		case 4:
			// End:0x345
			if(StandingStill)
			{
				// End:0x2CB
				if(bIsCrouched)
				{
					// End:0x2B4
					if(__NFUN_176__(__NFUN_195__(), 0.5000000))
					{
						__NFUN_259__('cd_recoil_singleframe1', Rate, 0.0500000, 13);						
					}
					else
					{
						__NFUN_259__('cd_recoil_singleframe2', Rate, 0.0500000, 13);
					}					
				}
				else
				{
					// End:0x30E
					if(bIsTrained)
					{
						// End:0x2F7
						if(__NFUN_176__(__NFUN_195__(), 0.5000000))
						{
							__NFUN_259__('sd1_recoil_singleframe3', Rate, 0.0500000, 13);							
						}
						else
						{
							__NFUN_259__('sd1_recoil_singleframe4', Rate, 0.0500000, 13);
						}						
					}
					else
					{
						// End:0x331
						if(__NFUN_176__(__NFUN_195__(), 0.5000000))
						{
							__NFUN_259__('sd2_recoil_singleframe1', Rate, 0.0500000, 13);							
						}
						else
						{
							__NFUN_259__('sd2_recoil_singleframe2', Rate, 0.0500000, 13);
						}
					}
				}
			}
		// End:0x413
		case 5:
			// End:0x410
			if(StandingStill)
			{
				// End:0x396
				if(bIsCrouched)
				{
					// End:0x37F
					if(__NFUN_176__(__NFUN_195__(), 0.5000000))
					{
						__NFUN_259__('cd_recoil_singleframe1', Rate, 0.0500000, 13);						
					}
					else
					{
						__NFUN_259__('cd_recoil_singleframe2', Rate, 0.0500000, 13);
					}					
				}
				else
				{
					// End:0x3D9
					if(bIsTrained)
					{
						// End:0x3C2
						if(__NFUN_176__(__NFUN_195__(), 0.5000000))
						{
							__NFUN_259__('sd1_recoil_singleframe3', Rate, 0.0500000, 13);							
						}
						else
						{
							__NFUN_259__('sd1_recoil_singleframe4', Rate, 0.0500000, 13);
						}						
					}
					else
					{
						// End:0x3FC
						if(__NFUN_176__(__NFUN_195__(), 0.5000000))
						{
							__NFUN_259__('sd2_recoil_singleframe1', Rate, 0.0500000, 13);							
						}
						else
						{
							__NFUN_259__('sd2_recoil_singleframe2', Rate, 0.0500000, 13);
						}
					}
				}
			}
			// End:0x738
			break;
		// End:0x456
		case 6:
			AnimBlendParams(13, 1.0000000, 0.0000000, 0.0000000, 'MALE01 spine1');
			WeaponBlendTime = 0.0500000;
			__NFUN_259__('sd_shoot_gas', Rate, 0.0500000, 13);
			// End:0x738
			break;
		// End:0x499
		case 7:
			AnimBlendParams(13, 1.0000000, 0.0000000, 0.0000000, 'MALE01 spine1');
			WeaponBlendTime = 0.0500000;
			__NFUN_259__('sc_throw', Rate, 0.0500000, 13);
			// End:0x738
			break;
		// End:0x528
		case 8:
			AnimBlendParams(13, 1.0000000, 0.0000000, 0.0000000, 'MALE01 spine1');
			WeaponBlendTime = 0.0500000;
			// End:0x4EB
			if(__NFUN_254__(FiringMode, 'SCISSORS1'))
			{
				__NFUN_259__('sg_throw_scissors', Rate, 0.0500000, 13);				
			}
			else
			{
				// End:0x511
				if(__NFUN_254__(FiringMode, 'MATCHES1'))
				{
					__NFUN_259__('sg_throw_match', Rate, 0.0500000, 13);					
				}
				else
				{
					__NFUN_259__('sg_throw', Rate, 0.1000000, 13);
				}
			}
			// End:0x738
			break;
		// End:0x716
		case 9:
			AnimBlendParams(13, 1.0000000, 0.0000000, 0.0000000, 'MALE01 spine1');
			WeaponBlendTime = 0.0500000;
			// End:0x57A
			if(__NFUN_254__(FiringMode, 'SHOVEL1'))
			{
				__NFUN_259__('sd_shovel1', Rate, 0.1000000, 13);				
			}
			else
			{
				// End:0x5D4
				if(__NFUN_254__(FiringMode, 'WEED1'))
				{
					// End:0x5B7
					if(P2Weapon(Weapon).bAltFiring)
					{
						__NFUN_259__('sd_shovel1', Rate, 0.1000000, 13);						
					}
					else
					{
						__NFUN_259__('sww_fire1', __NFUN_172__(Rate, float(10)), 0.0500000, 13);
					}					
				}
				else
				{
					// End:0x5FA
					if(__NFUN_254__(FiringMode, 'SHOVEL2'))
					{
						__NFUN_259__('sd_shovel2', Rate, 0.1000000, 13);						
					}
					else
					{
						// End:0x620
						if(__NFUN_254__(FiringMode, 'BATON1'))
						{
							__NFUN_259__('sd_baton1', Rate, 0.1000000, 13);							
						}
						else
						{
							// End:0x646
							if(__NFUN_254__(FiringMode, 'BATON2'))
							{
								__NFUN_259__('sd_baton2', Rate, 0.1000000, 13);								
							}
							else
							{
								// End:0x66C
								if(__NFUN_254__(FiringMode, 'CLIPPER1'))
								{
									__NFUN_259__('Vchop', Rate, 0.1000000, 13);									
								}
								else
								{
									// End:0x6C1
									if(__NFUN_254__(FiringMode, 'BASEBALLBAT1'))
									{
										// End:0x6A9
										if(P2Weapon(Weapon).bAltFiring)
										{
											__NFUN_259__('BatHit2', Rate, 0.1000000, 13);											
										}
										else
										{
											__NFUN_259__(GetAnimBating(), Rate, 0.1000000, 13);
										}										
									}
									else
									{
										// End:0x713
										if(__NFUN_254__(FiringMode, 'KATANA1'))
										{
											// End:0x6FE
											if(P2Weapon(Weapon).bAltFiring)
											{
												__NFUN_259__('KatanaHit2', Rate, 0.1000000, 13);												
											}
											else
											{
												__NFUN_259__(GetAnimKatana(), Rate, 0.1000000, 13);
											}
										}
									}
								}
							}
						}
					}
				}
			}
			// End:0x738
			break;
		// End:0xFFFF
		default:
			__NFUN_232__("Unknown EWeaponHoldStyle");
			// End:0x738
			break;
			break;
	}
	return;
}
