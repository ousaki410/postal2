Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Controller.GameEnded.BeginState'
function BeginState()
{
	// End:0x89
	if(__NFUN_119__(Pawn, none))
	{
		Pawn.bPhysicsAnimUpdate = false;
		Pawn.StopAnimating();
		Pawn.SimAnim.AnimRate = 0;
		Pawn.__NFUN_262__(false, false, false);
		Pawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		Pawn.__NFUN_3970__(0);
		Pawn.UnPossessed();
	}
	// End:0x97
	if(__NFUN_129__(bIsPlayer))
	{
		__NFUN_279__();
	}
	return;
}
