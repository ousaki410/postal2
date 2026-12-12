Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PawnDied'
function PawnDied()
{
	local @NULL P;

	// End:0x11
	if(__NFUN_119__(P, Pawn))
	{
		return;
	}
	EndZoom();
	// End:0x33
	if(__NFUN_119__(Pawn, none))
	{
		Pawn.RemoteRole = ROLE_SimulatedProxy;
	}
	// End:0x4A
	if(__NFUN_114__(ViewTarget, Pawn))
	{
		bBehindView = true;
	}
	super.PawnDied(P);
	return;
}
