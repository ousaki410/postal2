Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.DecideNextMove'
function DecideNextMove()
{
	// End:0xB6
	if(IsPostalDudeValid())
	{
		// End:0x1C
		if(ShouldUseRoar())
		{
			__NFUN_113__('Roar');			
		}
		else
		{
			// End:0x2F
			if(ShouldUseJumpStomp())
			{
				__NFUN_113__('JumpStomp');				
			}
			else
			{
				// End:0x42
				if(ShouldUseFireball())
				{
					__NFUN_113__('FireBall');					
				}
				else
				{
					// End:0x60
					if(__NFUN_130__(ShouldUseFlamethrower(), IsFacingPostalDudeForFlamethrower()))
					{
						__NFUN_113__('Flamethrower');						
					}
					else
					{
						// End:0x73
						if(ShouldUseStomp())
						{
							__NFUN_113__('Stomp');							
						}
						else
						{
							// End:0x86
							if(ShouldUseBite())
							{
								__NFUN_113__('Bite');								
							}
							else
							{
								// End:0xAC
								if(ShouldMoveToDude())
								{
									// End:0xA2
									if(CanUseFreeMovement())
									{
										__NFUN_113__('MoveToDude');										
									}
									else
									{
										__NFUN_113__('MoveToDudePathed');
									}									
								}
								else
								{
									__NFUN_113__('Idle');
								}
							}
						}
					}
				}
			}
		}		
	}
	else
	{
		__NFUN_113__('StartLayDown');
	}
	return;
}
