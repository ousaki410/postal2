Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.GameEnded.BeginState'
function BeginState()
{
	local @NULL P;

	EndZoom();
	bFire = 0;
	bAltFire = 0;
	// End:0xB6
	if(__NFUN_130__(__NFUN_119__(Pawn, none), __NFUN_151__(Pawn.Health, 0)))
	{
		Pawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		Pawn.__NFUN_3970__(0);
		Pawn.AmbientSound = none;
		Pawn.SimAnim.AnimRate = 0;
		Pawn.bPhysicsAnimUpdate = false;
		Pawn.StopAnimating();
		Pawn.__NFUN_262__(true, false, false);
	}
	bFrozen = true;
	// End:0xD7
	if(__NFUN_129__(bFixedCamera))
	{
		FindGoodView();
		bBehindView = true;
	}
	__NFUN_280__(5.0000000, false);
	__NFUN_3970__(0);
	// End:0x153
	foreach __NFUN_313__(Class'Engine.Pawn', P)
	{
		P.AmbientSound = none;
		P.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		// End:0x152
		if(__NFUN_151__(P.Health, 0))
		{
			P.__NFUN_262__(true, false, false);
			P.__NFUN_3970__(0);
		}		
	}	
	return;
}
