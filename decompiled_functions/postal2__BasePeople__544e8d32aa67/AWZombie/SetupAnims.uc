Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.SetupAnims'
simulated function SetupAnims()
{
	LinkAnims();
	// End:0x4E
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).GetClassicZombies()))
	{
		AnimGroupUsed = __NFUN_167__(2);		
	}
	else
	{
		AnimGroupUsed = __NFUN_167__(10);
	}
	// End:0x71
	if(bFloating)
	{
		MovementAnims[0] = 'z_bob';		
	}
	else
	{
		// End:0x8C
		if(__NFUN_154__(AnimGroupUsed, 0))
		{
			MovementAnims[0] = 'z_walk1';			
		}
		else
		{
			// End:0xA7
			if(__NFUN_154__(AnimGroupUsed, 1))
			{
				MovementAnims[0] = 'z_walk2';				
			}
			else
			{
				// End:0xC3
				if(__NFUN_154__(AnimGroupUsed, 2))
				{
					MovementAnims[0] = 'z_walk3';					
				}
				else
				{
					// End:0xDF
					if(__NFUN_154__(AnimGroupUsed, 3))
					{
						MovementAnims[0] = 'z_walk4';						
					}
					else
					{
						// End:0xFB
						if(__NFUN_154__(AnimGroupUsed, 4))
						{
							MovementAnims[0] = 'z_walk5';							
						}
						else
						{
							// End:0x117
							if(__NFUN_154__(AnimGroupUsed, 5))
							{
								MovementAnims[0] = 'z_walk6';								
							}
							else
							{
								// End:0x133
								if(__NFUN_154__(AnimGroupUsed, 6))
								{
									MovementAnims[0] = 'z_walk7';									
								}
								else
								{
									// End:0x14F
									if(__NFUN_154__(AnimGroupUsed, 7))
									{
										MovementAnims[0] = 'z_walk8';										
									}
									else
									{
										// End:0x16B
										if(__NFUN_154__(AnimGroupUsed, 8))
										{
											MovementAnims[0] = 'z_walk9';											
										}
										else
										{
											// End:0x184
											if(__NFUN_154__(AnimGroupUsed, 9))
											{
												MovementAnims[0] = 'z_walk10';
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
	TurnLeftAnim = MovementAnims[0];
	TurnRightAnim = MovementAnims[0];
	MovementAnims[0] = MovementAnims[0];
	MovementAnims[1] = MovementAnims[0];
	MovementAnims[2] = MovementAnims[0];
	MovementAnims[3] = MovementAnims[0];
	// End:0x206
	if(bIsFat)
	{
		// End:0x206
		if(__NFUN_181__(default.Fitness, Fitness))
		{
			Fitness = __NFUN_171__(0.5000000, Fitness);
		}
	}
	return;
}
