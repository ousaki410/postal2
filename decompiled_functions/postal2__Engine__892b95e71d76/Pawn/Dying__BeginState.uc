Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.Dying.BeginState'
function BeginState()
{
	// End:0x48
	if(__NFUN_130__(__NFUN_119__(LastStartSpot, none), __NFUN_176__(__NFUN_175__(LastStartTime, Level.TimeSeconds), float(6))))
	{
		LastStartSpot.LastSpawnCampTime = Level.TimeSeconds;
	}
	// End:0x7A
	if(__NFUN_130__(bTearOff, __NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer))))
	{
		LifeSpan = 1.0000000;		
	}
	else
	{
		__NFUN_280__(12.0000000, false);
	}
	__NFUN_3970__(2);
	bInvulnerableBody = true;
	// End:0xCC
	if(__NFUN_119__(Controller, none))
	{
		// End:0xC0
		if(Controller.bIsPlayer)
		{
			Controller.PawnDied(self);			
		}
		else
		{
			Controller.__NFUN_279__();
		}
	}
	return;
}
