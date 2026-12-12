Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalPawn.PlayWaiting'
simulated function PlayWaiting()
{
	// End:0x19
	if(__NFUN_154__(int(Physics), int(4)))
	{
		SetAnimFlying();		
	}
	else
	{
		// End:0x3B
		if(__NFUN_154__(int(Physics), int(2)))
		{
			// End:0x38
			if(__NFUN_129__(__NFUN_282__(1)))
			{
				PlayFalling();
			}			
		}
		else
		{
			SetAnimStanding();
		}
	}
	return;
}
