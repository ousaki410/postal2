Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PlayWaiting'
simulated function PlayWaiting()
{
	// End:0x19
	if(__NFUN_154__(int(Physics), int(3)))
	{
		SetAnimTreading();		
	}
	else
	{
		// End:0x32
		if(__NFUN_154__(int(Physics), int(4)))
		{
			SetAnimFlying();			
		}
		else
		{
			// End:0x4B
			if(__NFUN_154__(int(Physics), int(11)))
			{
				SetAnimStoppedOnLadder();				
			}
			else
			{
				// End:0x7C
				if(__NFUN_130__(__NFUN_154__(int(Physics), int(2)), __NFUN_129__(__NFUN_281__('Dying'))))
				{
					// End:0x79
					if(__NFUN_129__(__NFUN_282__(1)))
					{
						PlayFalling();
					}					
				}
				else
				{
					// End:0x8E
					if(bMarching)
					{
						SetAnimMarching();						
					}
					else
					{
						// End:0xA0
						if(bProtesting)
						{
							SetAnimProtesting();							
						}
						else
						{
							// End:0xB2
							if(bIsKnockedOut)
							{
								PlayKnockedOutAnim();								
							}
							else
							{
								// End:0xC4
								if(bIsDeathCrawling)
								{
									SetAnimDeathCrawlWait();									
								}
								else
								{
									// End:0xD6
									if(bIsCrouched)
									{
										SetAnimCrouching();										
									}
									else
									{
										// End:0xE8
										if(bIsCowering)
										{
											PlayCoweringInBallAnim();											
										}
										else
										{
											SetAnimStanding();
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
	return;
}
