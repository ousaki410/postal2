Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.GameEnded.BeginState'
function BeginState()
{
	// End:0x9D
	if(__NFUN_119__(Pawn, none))
	{
		Pawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		// End:0x8E
		if(__NFUN_151__(Pawn.Health, 0))
		{
			Pawn.__NFUN_3970__(0);
			Pawn.bPhysicsAnimUpdate = false;
			Pawn.StopAnimating();
			Pawn.SimAnim.AnimRate = 0;
			Pawn.__NFUN_262__(false, false, false);
		}
		Pawn.UnPossessed();
	}
	// End:0xAB
	if(__NFUN_129__(bIsPlayer))
	{
		__NFUN_279__();
	}
	return;
}
