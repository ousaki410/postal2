Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalPawn.PlayMoving'
simulated function PlayMoving()
{
	// End:0x3A
	if(__NFUN_132__(__NFUN_154__(int(Physics), int(0)), __NFUN_130__(__NFUN_119__(Controller, none), Controller.bPreparingMove)))
	{
		PlayWaiting();		
	}
	else
	{
		// End:0x77
		if(__NFUN_154__(int(Physics), int(1)))
		{
			// End:0x5C
			if(bTrotting)
			{
				SetAnimTrotting();				
			}
			else
			{
				// End:0x6E
				if(bIsWalking)
				{
					SetAnimWalking();					
				}
				else
				{
					SetAnimRunning();
				}
			}			
		}
		else
		{
			// End:0x90
			if(__NFUN_154__(int(Physics), int(11)))
			{
				SetAnimClimbing();				
			}
			else
			{
				// End:0xA9
				if(__NFUN_154__(int(Physics), int(4)))
				{
					SetAnimFlying();					
				}
				else
				{
					// End:0xBB
					if(bTrotting)
					{
						SetAnimTrotting();						
					}
					else
					{
						// End:0xCD
						if(bIsWalking)
						{
							SetAnimWalking();							
						}
						else
						{
							SetAnimRunning();
						}
					}
				}
			}
		}
	}
	return;
}
