Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PlayDyingAnim'
simulated function PlayDyingAnim()
{
	local Class DamageType;

	// End:0x31
	if(__NFUN_130__(__NFUN_154__(int(PawnInitialState), int(19)), __NFUN_255__(StartAnimation, 'None')))
	{
		__NFUN_259__(StartAnimation, 50000.0000000);		
	}
	else
	{
		// End:0x50
		if(bIsCowering)
		{
			__NFUN_259__(GetAnimDeathCowering(), 1.0000000, 0.3000000);			
		}
		else
		{
			// End:0x9B
			if(__NFUN_132__(bIsDeathCrawling, bIsKnockedOut))
			{
				// End:0x85
				if(__NFUN_114__(myHead, none))
				{
					__NFUN_259__(GetAnimDeathCrawlDeath(), 3.0000000, 0.3000000);					
				}
				else
				{
					__NFUN_259__(GetAnimDeathCrawlDeath(), 1.0000000, 0.3000000);
				}				
			}
			else
			{
				// End:0xBA
				if(bIsCrouched)
				{
					__NFUN_259__(GetAnimDeathCrouch(), 3.0000000, 0.3000000);					
				}
				else
				{
					__NFUN_259__(GetAnimDeathFallForward(), 3.0000000, 0.3000000);
				}
			}
		}
	}
	return;
}
