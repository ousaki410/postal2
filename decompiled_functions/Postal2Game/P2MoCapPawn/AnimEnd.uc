Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.AnimEnd'
simulated event AnimEnd()
{
	local int Channel;

	// End:0x10
	if(bReplicateAnimations)
	{
		SimAnimChannel = 0;
	}
	// End:0x2B
	if(__NFUN_154__(Channel, 0))
	{
		ChangePhysicsAnimUpdate(true);
		PlayWaiting();		
	}
	else
	{
		// End:0x4C
		if(__NFUN_154__(Channel, 15))
		{
			AnimBlendToAlpha(15, 0.0000000, 0.1000000);			
		}
		else
		{
			// End:0x6D
			if(__NFUN_154__(Channel, 14))
			{
				AnimBlendToAlpha(14, 0.0000000, 0.2000000);				
			}
			else
			{
				// End:0x99
				if(__NFUN_154__(Channel, 13))
				{
					AnimBlendToAlpha(13, 0.0000000, WeaponBlendTime);
					WeaponBlendTime = 0.0000000;					
				}
				else
				{
					// End:0xBA
					if(__NFUN_154__(Channel, 12))
					{
						AnimBlendToAlpha(12, 0.0000000, 0.1000000);						
					}
					else
					{
						// End:0xEF
						if(__NFUN_154__(Channel, 1))
						{
							// End:0xDE
							if(__NFUN_154__(int(Physics), int(2)))
							{
								PlayFalling();								
							}
							else
							{
								AnimBlendToAlpha(1, 0.0000000, 0.1000000);
							}
						}
					}
				}
			}
		}
	}
	return;
}
