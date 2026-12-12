Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.SetAnimWalking'
simulated function SetAnimWalking()
{
	// End:0x19
	if(bFloating)
	{
		MovementAnims[0] = 'z_bob';		
	}
	else
	{
		// End:0x34
		if(__NFUN_154__(AnimGroupUsed, 0))
		{
			MovementAnims[0] = 'z_walk1';			
		}
		else
		{
			// End:0x4F
			if(__NFUN_154__(AnimGroupUsed, 1))
			{
				MovementAnims[0] = 'z_walk2';				
			}
			else
			{
				// End:0x6B
				if(__NFUN_154__(AnimGroupUsed, 2))
				{
					MovementAnims[0] = 'z_walk3';					
				}
				else
				{
					// End:0x87
					if(__NFUN_154__(AnimGroupUsed, 3))
					{
						MovementAnims[0] = 'z_walk4';						
					}
					else
					{
						// End:0xA3
						if(__NFUN_154__(AnimGroupUsed, 4))
						{
							MovementAnims[0] = 'z_walk5';							
						}
						else
						{
							// End:0xBF
							if(__NFUN_154__(AnimGroupUsed, 5))
							{
								MovementAnims[0] = 'z_walk6';								
							}
							else
							{
								// End:0xDB
								if(__NFUN_154__(AnimGroupUsed, 6))
								{
									MovementAnims[0] = 'z_walk7';									
								}
								else
								{
									// End:0xF4
									if(__NFUN_154__(AnimGroupUsed, 7))
									{
										MovementAnims[0] = 'z_walk8';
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
	return;
}
