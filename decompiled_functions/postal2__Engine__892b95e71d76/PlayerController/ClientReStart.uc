Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ClientReStart'
function ClientReStart()
{
	// End:0x36
	if(__NFUN_130__(__NFUN_119__(Pawn, none), Pawn.bTearOff))
	{
		Pawn.Controller = none;
		Pawn = none;
	}
	// End:0x4A
	if(__NFUN_114__(Pawn, none))
	{
		__NFUN_113__('WaitingForPawn');
		return;
	}
	Pawn.ClientReStart();
	SetViewTarget(Pawn);
	bBehindView = Pawn.PointOfView();
	CleanOutSavedMoves();
	EnterStartState();
	return;
}
