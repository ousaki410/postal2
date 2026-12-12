Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetAnimRunning'
simulated function SetAnimRunning()
{
	local byte hold;

	// End:0x30
	if(__NFUN_132__(__NFUN_154__(int(mood), int(2)), __NFUN_154__(int(mood), int(1))))
	{
		RotationRate = CombatRotationRate;		
	}
	else
	{
		RotationRate = default.RotationRate;
	}
	// End:0xB2
	if(__NFUN_119__(MyBodyFire, none))
	{
		TurnLeftAnim = 's_run1a';
		TurnRightAnim = 's_run1a';
		MovementAnims[0] = 's_run1a';
		// End:0x86
		if(__NFUN_129__(AllowBackpeddle()))
		{
			MovementAnims[1] = MovementAnims[0];			
		}
		else
		{
			MovementAnims[1] = 's_runback';
		}
		MovementAnims[2] = 's_run1a';
		MovementAnims[3] = 's_run1a';		
	}
	else
	{
		// End:0x132
		if(Controller.__NFUN_281__('RunningBlind'))
		{
			TurnLeftAnim = 'pl_run_blind';
			TurnRightAnim = 'pl_run_blind';
			MovementAnims[0] = 'pl_run_blind';
			// End:0x106
			if(__NFUN_129__(AllowBackpeddle()))
			{
				MovementAnims[1] = MovementAnims[0];				
			}
			else
			{
				MovementAnims[1] = 's_runback';
			}
			MovementAnims[2] = 'pl_run_blind';
			MovementAnims[3] = 'pl_run_blind';			
		}
		else
		{
			hold = GetWeaponHoldStyle();
			// End:0x157
			if(__NFUN_119__(MyWeapAttach, none))
			{
				wpattach = MyWeapAttach;				
			}
			else
			{
				// End:0x17B
				if(__NFUN_119__(Weapon, none))
				{
					wpattach = WeaponAttachment(Weapon.ThirdPersonActor);
				}
			}
			// End:0x886
			if(__NFUN_130__(__NFUN_155__(int(hold), int(0)), __NFUN_154__(int(mood), int(2))))
			{
				switch(GetWeaponHoldStyle())
				{
					// End:0x272
					case 1:
						// End:0x1FB
						if(__NFUN_129__(self.__NFUN_303__('xMpPawn')))
						{
							// End:0x1ED
							if(bIsTrained)
							{
								// End:0x1DF
								if(__NFUN_176__(__NFUN_195__(), 0.5000000))
								{
									useanim1 = 'ss_run';									
								}
								else
								{
									useanim1 = 'ss_run2';
								}								
							}
							else
							{
								useanim1 = 's_run2';
							}							
						}
						else
						{
							useanim1 = 'ss_run3';
						}
						TurnLeftAnim = 'ss_base_singleframe';
						TurnRightAnim = 'ss_base_singleframe';
						MovementAnims[0] = useanim1;
						// End:0x246
						if(__NFUN_129__(AllowBackpeddle()))
						{
							MovementAnims[1] = MovementAnims[0];							
						}
						else
						{
							MovementAnims[1] = 'ss_runback';
						}
						MovementAnims[2] = 'ss_strafel';
						MovementAnims[3] = 'ss_strafer';
						// End:0x883
						break;
					// End:0x2E3
					case 2:
						TurnLeftAnim = 'sb2_base_singleframe';
						TurnRightAnim = 'sb2_base_singleframe';
						MovementAnims[0] = 'sb2_run';
						// End:0x2B7
						if(__NFUN_129__(AllowBackpeddle()))
						{
							MovementAnims[1] = MovementAnims[0];							
						}
						else
						{
							MovementAnims[1] = 'sb2_run';
						}
						MovementAnims[2] = 'sb2_strafel';
						MovementAnims[3] = 'sb2_strafer';
						// End:0x883
						break;
					// End:0x354
					case 3:
						TurnLeftAnim = 'sb3_base_singleframe';
						TurnRightAnim = 'sb3_base_singleframe';
						MovementAnims[0] = 'sb3_run';
						// End:0x328
						if(__NFUN_129__(AllowBackpeddle()))
						{
							MovementAnims[1] = MovementAnims[0];							
						}
						else
						{
							MovementAnims[1] = 'sb3_run';
						}
						MovementAnims[2] = 'sb3_strafel';
						MovementAnims[3] = 'sb3_strafer';
						// End:0x883
						break;
					// End:0x41E
					case 4:
						// End:0x3B2
						if(bIsTrained)
						{
							TurnLeftAnim = 'sd1_base2';
							TurnRightAnim = 'sd1_base2';
							MovementAnims[0] = 'sd1_run';
							// End:0x3A2
							if(__NFUN_129__(AllowBackpeddle()))
							{
								MovementAnims[1] = MovementAnims[0];								
							}
							else
							{
								MovementAnims[1] = 'sd1_runback';
							}							
						}
						else
						{
							TurnLeftAnim = 'sd2_base';
							TurnRightAnim = 'sd2_base';
							MovementAnims[0] = 'sd2_run';
							// End:0x3F2
							if(__NFUN_129__(AllowBackpeddle()))
							{
								MovementAnims[1] = MovementAnims[0];								
							}
							else
							{
								MovementAnims[1] = 'sd1_runback';
							}
						}
						MovementAnims[2] = 'sd2_strafel';
						MovementAnims[3] = 'sd2_strafer';
						// End:0x883
						break;
					// End:0x4E8
					case 5:
						// End:0x47C
						if(bIsTrained)
						{
							TurnLeftAnim = 'sd1_base';
							TurnRightAnim = 'sd1_base';
							MovementAnims[0] = 'sd1_run';
							// End:0x46C
							if(__NFUN_129__(AllowBackpeddle()))
							{
								MovementAnims[1] = MovementAnims[0];								
							}
							else
							{
								MovementAnims[1] = 'sd1_runback';
							}							
						}
						else
						{
							TurnLeftAnim = 'sd2_base';
							TurnRightAnim = 'sd2_base';
							MovementAnims[0] = 'sd2_run';
							// End:0x4BC
							if(__NFUN_129__(AllowBackpeddle()))
							{
								MovementAnims[1] = MovementAnims[0];								
							}
							else
							{
								MovementAnims[1] = 'sd1_runback';
							}
						}
						MovementAnims[2] = 'sd2_strafel';
						MovementAnims[3] = 'sd2_strafer';
						// End:0x883
						break;
					// End:0x53C
					case 6:
						TurnLeftAnim = 'sd_base_gas';
						TurnRightAnim = 'sd_base_gas';
						MovementAnims[0] = 'sd_run_gas';
						MovementAnims[1] = 'sd_run_gas';
						MovementAnims[2] = 's_strafel';
						MovementAnims[3] = 's_strafer';
						// End:0x883
						break;
					// End:0x590
					case 7:
						TurnLeftAnim = 'sc_base';
						TurnRightAnim = 'sc_base';
						MovementAnims[0] = 'sc_run';
						MovementAnims[1] = 'sc_run';
						MovementAnims[2] = 'sc_run';
						MovementAnims[3] = 'sc_run';
						// End:0x883
						break;
					// End:0x5E4
					case 8:
						TurnLeftAnim = 'sg_base';
						TurnRightAnim = 'sg_base';
						MovementAnims[0] = 'sg_run';
						MovementAnims[1] = 'sg_run';
						MovementAnims[2] = 'sg_run';
						MovementAnims[3] = 'sg_run';
						// End:0x883
						break;
					// End:0x85C
					case 9:
						// End:0x677
						if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_132__(__NFUN_254__(wpattach.FiringMode, 'SHOVEL1'), __NFUN_254__(wpattach.FiringMode, 'WEED1'))))
						{
							TurnLeftAnim = 'sd_base';
							TurnRightAnim = 'sd_base';
							MovementAnims[0] = 'sd_run';
							MovementAnims[1] = 'sd_run';
							MovementAnims[2] = 'sd_run';
							MovementAnims[3] = 'sd_run';							
						}
						else
						{
							// End:0x6EB
							if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'CLIPPER1')))
							{
								TurnLeftAnim = 'shears_idle';
								TurnRightAnim = 'shears_idle';
								MovementAnims[0] = 'HTrun';
								MovementAnims[1] = 'HTrun';
								MovementAnims[2] = 'HTrun';
								MovementAnims[3] = 'HTrun';								
							}
							else
							{
								// End:0x75F
								if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'BASEBALLBAT1')))
								{
									TurnLeftAnim = 'BatIdle';
									TurnRightAnim = 'BatIdle';
									MovementAnims[0] = 'sd_run';
									MovementAnims[1] = 'sd_run';
									MovementAnims[2] = 'sd_run';
									MovementAnims[3] = 'sd_run';									
								}
								else
								{
									// End:0x7F0
									if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'KATANA1')))
									{
										TurnLeftAnim = 'KatanaIdle';
										TurnRightAnim = 'KatanaIdle';
										MovementAnims[0] = 's_run2';
										// End:0x7C4
										if(__NFUN_129__(AllowBackpeddle()))
										{
											MovementAnims[1] = MovementAnims[0];											
										}
										else
										{
											MovementAnims[1] = 's_runback';
										}
										MovementAnims[2] = 's_run2';
										MovementAnims[3] = 's_run2';										
									}
									else
									{
										TurnLeftAnim = 's_base1';
										TurnRightAnim = 's_base1';
										MovementAnims[0] = 's_run2';
										// End:0x830
										if(__NFUN_129__(AllowBackpeddle()))
										{
											MovementAnims[1] = MovementAnims[0];											
										}
										else
										{
											MovementAnims[1] = 's_runback';
										}
										MovementAnims[2] = 's_run2';
										MovementAnims[3] = 's_run2';
									}
								}
							}
						}
						// End:0x883
						break;
					// End:0x861
					case 0:
					// End:0xFFFF
					default:
						__NFUN_232__("Unknown EWeaponHoldStyle");
						// End:0x883
						break;
						break;
				}				
			}
			else
			{
				TurnLeftAnim = 's_turn1';
				TurnRightAnim = 's_turn1';
				// End:0x92D
				if(__NFUN_154__(int(mood), int(1)))
				{
					// End:0x92A
					if(__NFUN_132__(__NFUN_114__(PersonController(Controller), none), __NFUN_129__(PersonController(Controller).CalcScaredRunAnim())))
					{
						MovementAnims[0] = 's_run1t1';
						// End:0x901
						if(__NFUN_129__(AllowBackpeddle()))
						{
							MovementAnims[1] = MovementAnims[0];							
						}
						else
						{
							MovementAnims[1] = 's_runback';
						}
						MovementAnims[2] = 's_run1t1';
						MovementAnims[3] = 's_run1t1';
					}					
				}
				else
				{
					// End:0x98C
					if(bIsFeminine)
					{
						MovementAnims[0] = 'sf_run2';
						// End:0x960
						if(__NFUN_129__(AllowBackpeddle()))
						{
							MovementAnims[1] = MovementAnims[0];							
						}
						else
						{
							MovementAnims[1] = 's_runback';
						}
						MovementAnims[2] = 'sf_run2';
						MovementAnims[3] = 'sf_run2';						
					}
					else
					{
						MovementAnims[0] = 's_run2';
						// End:0x9B6
						if(__NFUN_129__(AllowBackpeddle()))
						{
							MovementAnims[1] = MovementAnims[0];							
						}
						else
						{
							MovementAnims[1] = 's_runback';
						}
						MovementAnims[2] = 's_run2';
						MovementAnims[3] = 's_run2';
					}
				}
			}
		}
	}
	return;
}
