Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PlayLandingAnimation'
simulated event PlayLandingAnimation()
{
	local float impactVel;

	// End:0x0D
	if(__NFUN_281__('Dying'))
	{
		return;
	}
	// End:0x2E
	if(__NFUN_132__(__NFUN_177__(impactVel, 0.0600000), __NFUN_282__(1)))
	{
		PlayWaiting();		
	}
	else
	{
		// End:0x3D
		if(__NFUN_129__(__NFUN_282__(0)))
		{
			PlayWaiting();
		}
	}
	return;
}
