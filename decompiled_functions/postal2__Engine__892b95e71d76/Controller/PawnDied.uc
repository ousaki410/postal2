Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Controller.PawnDied'
function PawnDied()
{
	local @NULL P;

	// End:0x11
	if(__NFUN_119__(Pawn, P))
	{
		return;
	}
	// End:0x3C
	if(__NFUN_119__(Pawn, none))
	{
		__NFUN_267__(Pawn.Location);
		Pawn.UnPossessed();
	}
	Pawn = none;
	PendingMover = none;
	// End:0x6A
	if(bIsPlayer)
	{
		// End:0x67
		if(__NFUN_129__(__NFUN_281__('GameEnded')))
		{
			__NFUN_113__('Dead');
		}		
	}
	else
	{
		__NFUN_279__();
	}
	return;
}
