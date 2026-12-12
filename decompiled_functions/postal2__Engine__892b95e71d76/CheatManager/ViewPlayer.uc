Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CheatManager.ViewPlayer'
exec function ViewPlayer()
{
	local string S;

	P = Outer.Level.ControllerList;
	J0x1D:

	// End:0x77 [Loop If]
	if(__NFUN_119__(P, none))
	{
		// End:0x60
		if(__NFUN_130__(P.bIsPlayer, __NFUN_124__(P.PlayerReplicationInfo.PlayerName, S)))
		{
			// [Explicit Break]
			goto J0x77;
		}
		P = P.nextController;
		// [Loop Continue]
		goto J0x1D;
	}
	J0x77:

	// End:0xE3
	if(__NFUN_119__(P.Pawn, none))
	{
		Outer.ClientMessage(__NFUN_168__(Outer.ViewingFrom, P.PlayerReplicationInfo.PlayerName), 'Event');
		Outer.SetViewTarget(P.Pawn);
	}
	Outer.bBehindView = __NFUN_119__(Outer.ViewTarget, Outer.Pawn);
	// End:0x13B
	if(Outer.bBehindView)
	{
		Outer.ViewTarget.BecomeViewTarget();
	}
	return;
}
