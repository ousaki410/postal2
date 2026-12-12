Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PlayMoving'
simulated function PlayMoving()
{
	// End:0x3A
	if(__NFUN_132__(__NFUN_154__(int(Physics), int(0)), __NFUN_130__(__NFUN_119__(Controller, none), Controller.bPreparingMove)))
	{
		PlayWaiting();		
	}
	else
	{
		// End:0xBF
		if(__NFUN_154__(int(Physics), int(1)))
		{
			// End:0x5C
			if(bMarching)
			{
				SetAnimMarching();				
			}
			else
			{
				// End:0x6E
				if(bProtesting)
				{
					SetAnimProtesting();					
				}
				else
				{
					// End:0x80
					if(bIsKnockedOut)
					{
						PlayKnockedOutAnim();						
					}
					else
					{
						// End:0x92
						if(bIsDeathCrawling)
						{
							SetAnimDeathCrawling();							
						}
						else
						{
							// End:0xA4
							if(bIsCrouched)
							{
								SetAnimCrouchWalking();								
							}
							else
							{
								// End:0xB6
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
		}
		else
		{
			// End:0xD8
			if(__NFUN_154__(int(Physics), int(3)))
			{
				SetAnimSwimming();				
			}
			else
			{
				// End:0xF1
				if(__NFUN_154__(int(Physics), int(11)))
				{
					SetAnimClimbing();					
				}
				else
				{
					// End:0x10A
					if(__NFUN_154__(int(Physics), int(4)))
					{
						SetAnimFlying();						
					}
					else
					{
						// End:0x11C
						if(bMarching)
						{
							SetAnimMarching();							
						}
						else
						{
							// End:0x12E
							if(bProtesting)
							{
								SetAnimProtesting();								
							}
							else
							{
								// End:0x140
								if(bIsKnockedOut)
								{
									PlayKnockedOutAnim();									
								}
								else
								{
									// End:0x152
									if(bIsDeathCrawling)
									{
										SetAnimDeathCrawling();										
									}
									else
									{
										// End:0x164
										if(bIsCrouched)
										{
											SetAnimCrouchWalking();											
										}
										else
										{
											// End:0x176
											if(bIsCowering)
											{
												PlayCoweringInBallAnim();												
											}
											else
											{
												// End:0x188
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
						}
					}
				}
			}
		}
	}
	return;
}
